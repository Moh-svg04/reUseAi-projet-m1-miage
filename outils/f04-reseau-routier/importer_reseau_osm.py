"""F04 — Import du réseau routier de Paris depuis OpenStreetMap (API Overpass).

Produit src/main/resources/db/demo/R__demo_f04_itineraire.sql, chargé par Flyway avec le profil « demo ».
Repris de la démarche du projet « Graphe et Open Data » (L3) : requête Overpass, nettoyage, construction du graphe,
rattachement des lieux au nœud le plus proche (ici fait par le back, au moment du calcul).

Usage (depuis la racine du dépôt, Python 3.10+, aucune bibliothèque à installer) :
    python3 outils/f04-reseau-routier/importer_reseau_osm.py
    python3 outils/f04-reseau-routier/importer_reseau_osm.py --detail complet   # ajoute les rues résidentielles
    python3 outils/f04-reseau-routier/importer_reseau_osm.py --depuis outils/f04-reseau-routier/donnees/overpass.json

Étapes :
  1. Télécharger les voies carrossables de la zone (ou relire un export déjà téléchargé).
  2. Garder comme sommets les seuls CARREFOURS (nœud partagé par plusieurs voies) et les extrémités de voies :
     les nœuds intermédiaires ne servent qu'à dessiner la courbe de la rue. Le graphe est ainsi beaucoup plus petit,
     et la longueur d'un tronçon reste la vraie longueur de la rue (somme le long de sa géométrie).
  3. Orienter : une voie à sens unique (oneway, rond-point, autoroute) ne donne qu'un arc.
  4. Durée = longueur / vitesse autorisée (maxspeed, sinon une vitesse par défaut selon le type de voie).
  5. Ne garder que la plus grande composante FORTEMENT CONNEXE : depuis n'importe quel carrefour, on peut aller à
     n'importe quel autre. Sinon un lieu raccroché à un petit morceau coupé du reste (bord de la zone, impasse à sens
     unique) serait inaccessible.
  6. Écrire le SQL.
"""
from __future__ import annotations

import argparse
import json
import math
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from collections import defaultdict
from pathlib import Path

RACINE = Path(__file__).resolve().parents[2]
SORTIE_SQL = RACINE / "src/main/resources/db/demo/R__demo_f04_itineraire.sql"
DOSSIER_DONNEES = Path(__file__).resolve().parent / "donnees"
OVERPASS_SERVEURS = [
    "https://overpass-api.de/api/interpreter",
    "https://overpass.kumi.systems/api/interpreter",
    "https://overpass.private.coffee/api/interpreter",
]

# Zone couverte : tous les lieux du jeu de démo (lat 48.8265–48.8925, lon 2.285–2.405) avec une marge d'environ 1 km.
BBOX_PAR_DEFAUT = (48.815, 2.270, 48.905, 2.420)  # sud, ouest, nord, est

TYPES_PRINCIPAUX = ["motorway", "motorway_link", "trunk", "trunk_link", "primary", "primary_link",
                    "secondary", "secondary_link", "tertiary", "tertiary_link"]
TYPES_COMPLETS = TYPES_PRINCIPAUX + ["residential", "unclassified", "living_street"]

# Vitesses par défaut (km/h) quand maxspeed est absent. Paris est limité à 30 km/h sauf exceptions (2021),
# le boulevard périphérique (motorway) à 50 km/h (2024).
VITESSE_DEFAUT = {
    "motorway": 50, "motorway_link": 30, "trunk": 50, "trunk_link": 30,
    "primary": 50, "primary_link": 30, "secondary": 30, "secondary_link": 30,
    "tertiary": 30, "tertiary_link": 30, "residential": 30, "unclassified": 30, "living_street": 20,
}
VITESSE_TEXTE = {"FR:urban": 50, "FR:zone30": 30, "FR:walk": 6, "FR:rural": 80, "FR:motorway": 130}

RAYON_TERRE_M = 6_371_000.0


def haversine_m(lat1: float, lon1: float, lat2: float, lon2: float) -> float:
    """Même formule que Coordonnees.distanceKm() côté Java, en mètres."""
    d_lat = math.radians(lat2 - lat1)
    d_lon = math.radians(lon2 - lon1)
    a = math.sin(d_lat / 2) ** 2 + math.cos(math.radians(lat1)) * math.cos(math.radians(lat2)) * math.sin(d_lon / 2) ** 2
    return 2 * RAYON_TERRE_M * math.asin(math.sqrt(a))


# ---------------------------------------------------------------- 1. téléchargement

def requete_overpass(bbox: tuple[float, float, float, float], types: list[str]) -> str:
    sud, ouest, nord, est = bbox
    filtre_types = "|".join(types)
    # on exclut les voies interdites aux véhicules (accès privé, zone piétonne…)
    return f"""
[out:json][timeout:180];
(
  way["highway"~"^({filtre_types})$"]
     ["access"!~"^(no|private)$"]["motor_vehicle"!~"^(no|private)$"]["area"!="yes"]
     ({sud},{ouest},{nord},{est});
);
out body;
>;
out skel qt;
""".strip()


def telecharger(requete: str) -> dict:
    """Interroge les serveurs Overpass l'un après l'autre, avec plusieurs tentatives : les serveurs publics sont
    souvent surchargés (erreurs 429, 502, 503, 504) et répondent de nouveau quelques secondes plus tard."""
    donnees = urllib.parse.urlencode({"data": requete}).encode("utf-8")
    derniere_erreur = None
    for tentative in range(1, 4):
        for url in OVERPASS_SERVEURS:
            demande = urllib.request.Request(url, data=donnees, headers={
                "Content-Type": "application/x-www-form-urlencoded",
                "User-Agent": "Revive-F04/1.0 (projet etudiant M1 MIAGE)",
            })
            try:
                print(f"  tentative {tentative} sur {url}")
                with urllib.request.urlopen(demande, timeout=300) as reponse:
                    return json.loads(reponse.read().decode("utf-8"))
            except (urllib.error.URLError, TimeoutError, json.JSONDecodeError) as erreur:
                print(f"  échec : {erreur}")
                derniere_erreur = erreur
        time.sleep(20 * tentative)
    sys.exit(f"Aucun serveur Overpass n'a répondu (dernière erreur : {derniere_erreur}). Réessayer plus tard.")


# ---------------------------------------------------------------- 2 à 4. construction du graphe

def vitesse_kmh(tags: dict) -> float:
    brute = tags.get("maxspeed", "")
    if brute in VITESSE_TEXTE:
        return VITESSE_TEXTE[brute]
    nombre = re.match(r"^\s*(\d+)", brute)
    if nombre and int(nombre.group(1)) > 0:
        return float(nombre.group(1))
    return float(VITESSE_DEFAUT.get(tags.get("highway", ""), 30))


def sens(tags: dict) -> tuple[bool, bool]:
    """(on peut aller dans le sens du tracé, on peut aller à contresens)."""
    oneway = tags.get("oneway", "")
    if oneway in ("-1", "reverse"):
        return False, True
    if oneway in ("yes", "true", "1"):
        return True, False
    if oneway == "no":
        return True, True
    if tags.get("junction") in ("roundabout", "circular") or tags.get("highway") in ("motorway", "motorway_link"):
        return True, False
    return True, True


def construire_graphe(osm: dict) -> tuple[dict[int, tuple[float, float]], dict[tuple[int, int], dict]]:
    positions: dict[int, tuple[float, float]] = {}
    voies = []
    for element in osm.get("elements", []):
        if element["type"] == "node":
            positions[element["id"]] = (element["lat"], element["lon"])
        elif element["type"] == "way" and len(element.get("nodes", [])) >= 2:
            voies.append(element)

    # un nœud est un carrefour s'il apparaît dans plusieurs voies (ou deux fois dans la même : boucle)
    utilisations: dict[int, int] = defaultdict(int)
    for voie in voies:
        for noeud in voie["nodes"]:
            utilisations[noeud] += 1

    arcs: dict[tuple[int, int], dict] = {}

    def ajouter_arc(origine: int, destination: int, longueur: float, voie: dict) -> None:
        if origine == destination:
            return
        tags = voie.get("tags", {})
        duree = longueur / (vitesse_kmh(tags) / 3.6)
        existant = arcs.get((origine, destination))
        if existant is None or longueur < existant["longueur"]:  # deux voies parallèles : on garde la plus courte
            arcs[(origine, destination)] = {"longueur": longueur, "duree": duree,
                                            "type": tags.get("highway", "inconnu"), "nom": tags.get("name")}

    for voie in voies:
        noeuds = [n for n in voie["nodes"] if n in positions]
        if len(noeuds) < 2:
            continue
        aller, retour = sens(voie.get("tags", {}))
        debut = noeuds[0]
        longueur = 0.0
        for precedent, courant in zip(noeuds, noeuds[1:]):
            longueur += haversine_m(*positions[precedent], *positions[courant])
            est_coupure = courant == noeuds[-1] or utilisations[courant] > 1
            if est_coupure:
                if aller:
                    ajouter_arc(debut, courant, longueur, voie)
                if retour:
                    ajouter_arc(courant, debut, longueur, voie)
                debut = courant
                longueur = 0.0

    sommets = {n for arc in arcs for n in arc}
    return {n: positions[n] for n in sommets}, arcs


# ---------------------------------------------------------------- 5. plus grande composante fortement connexe

def plus_grande_composante(sommets: set[int], arcs: dict[tuple[int, int], dict]) -> set[int]:
    """Kosaraju en itératif (pas de récursion : des dizaines de milliers de nœuds)."""
    successeurs: dict[int, list[int]] = defaultdict(list)
    predecesseurs: dict[int, list[int]] = defaultdict(list)
    for origine, destination in arcs:
        successeurs[origine].append(destination)
        predecesseurs[destination].append(origine)

    ordre: list[int] = []
    vus: set[int] = set()
    for depart in sommets:
        if depart in vus:
            continue
        vus.add(depart)
        pile = [(depart, iter(successeurs[depart]))]
        while pile:
            noeud, suivants = pile[-1]
            for voisin in suivants:
                if voisin not in vus:
                    vus.add(voisin)
                    pile.append((voisin, iter(successeurs[voisin])))
                    break
            else:
                pile.pop()
                ordre.append(noeud)

    meilleure: set[int] = set()
    affectes: set[int] = set()
    for depart in reversed(ordre):
        if depart in affectes:
            continue
        composante = {depart}
        affectes.add(depart)
        pile = [depart]
        while pile:
            noeud = pile.pop()
            for voisin in predecesseurs[noeud]:
                if voisin not in affectes:
                    affectes.add(voisin)
                    composante.add(voisin)
                    pile.append(voisin)
        if len(composante) > len(meilleure):
            meilleure = composante
    return meilleure


# ---------------------------------------------------------------- 6. SQL

def texte_sql(valeur: str | None) -> str:
    return "NULL" if valeur is None else "'" + valeur.replace("'", "''")[:200] + "'"


def ecrire_sql(positions: dict[int, tuple[float, float]], arcs: dict[tuple[int, int], dict], chemin: Path,
               bbox: tuple[float, float, float, float], detail: str) -> None:
    lignes = [
        "-- F04 : réseau routier de Paris, GÉNÉRÉ par outils/f04-reseau-routier/importer_reseau_osm.py : ne pas modifier à la main.",
        f"-- Source : OpenStreetMap (© contributeurs OpenStreetMap, licence ODbL), zone {bbox}, détail « {detail} ».",
        f"-- {len(positions)} carrefours, {len(arcs)} tronçons orientés (plus grande composante fortement connexe).",
        "-- Idempotent : on vide puis on remplit les deux tables de F04 (et seulement elles) ; relancer le script",
        "-- remplace donc entièrement l'ancien réseau.",
        "DELETE FROM troncon_routier;",
        "DELETE FROM noeud_routier;",
        "",
    ]
    lot = 500
    noeuds = sorted(positions.items())
    for i in range(0, len(noeuds), lot):
        valeurs = ",\n".join(f"({n}, {lat:.7f}, {lon:.7f})" for n, (lat, lon) in noeuds[i:i + lot])
        lignes.append(f"INSERT INTO noeud_routier (id, latitude, longitude) VALUES\n{valeurs};")
    troncons = sorted(arcs.items())
    for i in range(0, len(troncons), lot):
        valeurs = ",\n".join(
            f"({o}, {d}, {a['longueur']:.2f}, {a['duree']:.2f}, {texte_sql(a['type'])}, {texte_sql(a['nom'])})"
            for (o, d), a in troncons[i:i + lot])
        lignes.append("INSERT INTO troncon_routier (noeud_origine_id, noeud_destination_id, longueur_m, duree_s, "
                      f"type_voie, nom_voie) VALUES\n{valeurs};")
    chemin.write_text("\n".join(lignes) + "\n", encoding="utf-8")


# ---------------------------------------------------------------- programme principal

def main(arguments: list[str]) -> None:
    parseur = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parseur.add_argument("--detail", choices=["principal", "complet"], default="principal",
                         help="principal : grands axes (défaut, ~quelques milliers de carrefours) ; "
                              "complet : avec les rues résidentielles (plus précis, plus gros)")
    parseur.add_argument("--bbox", type=float, nargs=4, metavar=("SUD", "OUEST", "NORD", "EST"), default=BBOX_PAR_DEFAUT)
    parseur.add_argument("--depuis", type=Path, help="relire un export Overpass déjà téléchargé au lieu d'appeler l'API")
    parseur.add_argument("--sortie", type=Path, default=SORTIE_SQL)
    options = parseur.parse_args(arguments)
    bbox = tuple(options.bbox)

    if options.depuis:
        osm = json.loads(options.depuis.read_text(encoding="utf-8"))
        print(f"Export relu : {options.depuis}")
    else:
        types = TYPES_COMPLETS if options.detail == "complet" else TYPES_PRINCIPAUX
        print(f"Requête Overpass ({options.detail}, zone {bbox})… cela peut prendre une minute.")
        osm = telecharger(requete_overpass(bbox, types))
        DOSSIER_DONNEES.mkdir(exist_ok=True)
        brut = DOSSIER_DONNEES / f"overpass_{options.detail}.json"
        brut.write_text(json.dumps(osm), encoding="utf-8")
        print(f"Export brut sauvegardé : {brut}")

    positions, arcs = construire_graphe(osm)
    print(f"Graphe brut : {len(positions)} carrefours, {len(arcs)} tronçons orientés")
    composante = plus_grande_composante(set(positions), arcs)
    positions = {n: p for n, p in positions.items() if n in composante}
    arcs = {(o, d): a for (o, d), a in arcs.items() if o in composante and d in composante}
    print(f"Plus grande composante fortement connexe : {len(positions)} carrefours, {len(arcs)} tronçons")
    if not arcs:
        sys.exit("Aucun tronçon : vérifier la zone (--bbox) ou la connexion à l'API Overpass.")

    options.sortie.parent.mkdir(parents=True, exist_ok=True)
    ecrire_sql(positions, arcs, options.sortie, bbox, options.detail)
    print(f"SQL écrit : {options.sortie} ({options.sortie.stat().st_size // 1024} Ko)")


if __name__ == "__main__":
    main(sys.argv[1:])
