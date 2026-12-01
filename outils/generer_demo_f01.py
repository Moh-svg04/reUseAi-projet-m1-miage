#!/usr/bin/env python3
"""Génère l'historique synthétique de demande pour F01 (prévision de la demande par zone).

Produit src/main/resources/db/demo/R__donnees_demo_f01_prevision.sql :
104 semaines de besoins historiques (statut SATISFAIT) pour les associations de la démo du socle.

Usage (depuis la racine du dépôt) :  python3 outils/generer_demo_f01.py
Graine fixe : relancer le script produit exactement le même fichier.

Les données sont SYNTHÉTIQUES : elles servent à vérifier que l'algorithme retrouve tendances
et saisons connues, pas à revendiquer une précision sur la demande réelle.
"""
import math
import random
from datetime import date, timedelta
from pathlib import Path

GRAINE = 2026
PREMIER_LUNDI = date(2024, 11, 25)
NB_SEMAINES = 105
BRUIT = 0.25            # ±25 % autour de la valeur théorique
TAUX_SEMAINES_VIDES = 0.05
SORTIE = Path(__file__).resolve().parent.parent / "src/main/resources/db/demo/R__donnees_demo_f01_prevision.sql"

# Forme de la demande par catégorie (niveau hebdomadaire moyen pour une association « type »)
#   niveau, tendance (variation relative sur les 104 semaines), amplitude saisonnière, semaine du pic
CATEGORIES = {
    "VETEMENTS":      (6.0, 0.00, 4.0, 3),    # pic en janvier
    "MOBILITE":       (2.0, 0.00, 2.0, 20),   # pic en mai
    "JOUETS":         (3.0, 0.00, 3.0, 50),   # pic en décembre
    "MOBILIER":       (3.0, 0.50, 0.5, 10),   # tendance +50 %, saison faible
    "ELECTROMENAGER": (2.0, 0.20, 0.0, 1),    # tendance +20 %
    "LIVRES":         (4.0, 0.00, 0.0, 1),    # stable
    "VAISSELLE":      (3.0, 0.00, 0.0, 1),    # stable
    "LINGE":          (3.0, 0.00, 1.5, 46),   # pic en novembre
    "INFORMATIQUE":   (2.0, 0.30, 0.5, 37),   # tendance +30 %, rentrée
    "SPORT":          (2.0, 0.00, 1.0, 24),   # pic en juin
}

# Catégories demandées par chaque association (référence → {catégorie: facteur d'échelle})
# Zones : ASSO-01 et ASSO-04 = Paris Nord ; ASSO-02 et ASSO-05 = Paris Est ; ASSO-03 = Paris Sud ; Paris Centre = aucune.
ASSOCIATIONS = {
    "ASSO-01": {"MOBILIER": 1.0, "VAISSELLE": 1.0, "LINGE": 1.0, "VETEMENTS": 0.8, "ELECTROMENAGER": 0.7},
    "ASSO-04": {"MOBILIER": 0.9, "ELECTROMENAGER": 1.0, "LINGE": 0.7, "VAISSELLE": 0.6},
    "ASSO-02": {"MOBILITE": 1.0, "VETEMENTS": 1.0, "ELECTROMENAGER": 0.6, "LIVRES": 0.5, "SPORT": 0.8},
    "ASSO-05": {"INFORMATIQUE": 1.0, "LIVRES": 1.0, "JOUETS": 0.6},
    "ASSO-03": {"JOUETS": 1.0, "VETEMENTS": 1.0, "MOBILIER": 0.6, "LIVRES": 0.7, "SPORT": 0.8},
}

# Série volontairement courte (cas « historique insuffisant ») : seulement les N dernières semaines
SERIES_COURTES = {("ASSO-03", "SPORT"): 8}


def semaine_de_l_annee(jour: date) -> int:
    """Semaine 1 à 52 (même convention que dans l'algorithme : (jour de l'année - 1) // 7 + 1, plafonnée à 52)."""
    return min((jour.timetuple().tm_yday - 1) // 7 + 1, 52)


def valeur_theorique(categorie: str, t: int, s: int, facteur: float) -> float:
    niveau, tendance, amplitude, pic = CATEGORIES[categorie]
    base = niveau * (1 + tendance * t / (NB_SEMAINES - 1))
    saison = amplitude * math.cos(2 * math.pi * (s - pic) / 52)
    return facteur * (base + saison)


def generer(hasard: random.Random) -> list[tuple[str, str, int, int, date]]:
    lignes = []
    for association, categories in ASSOCIATIONS.items():
        for categorie, facteur in categories.items():
            premiere = NB_SEMAINES - SERIES_COURTES.get((association, categorie), NB_SEMAINES)
            for t in range(premiere, NB_SEMAINES):
                lundi = PREMIER_LUNDI + timedelta(weeks=t)
                if hasard.random() < TAUX_SEMAINES_VIDES:
                    continue
                attendu = valeur_theorique(categorie, t, semaine_de_l_annee(lundi), facteur)
                quantite = round(attendu * (1 + hasard.uniform(-BRUIT, BRUIT)))
                if quantite <= 0:   # pas de besoin exprimé cette semaine (la table impose quantite > 0)
                    continue
                jour = lundi + timedelta(days=hasard.randint(0, 4))
                lignes.append((association, categorie, quantite, hasard.randint(1, 5), jour))
    return lignes


def en_sql(lignes) -> str:
    entete = f"""-- Historique synthétique de demande pour F01 (prévision de la demande par zone).
-- GÉNÉRÉ par outils/generer_demo_f01.py (graine {GRAINE}) : ne pas modifier à la main, relancer le script.
-- {len(lignes)} besoins au statut SATISFAIT sur {NB_SEMAINES} semaines, du {PREMIER_LUNDI} au {PREMIER_LUNDI + timedelta(weeks=NB_SEMAINES - 1)}.
-- Statut SATISFAIT : ces besoins passés ne perturbent pas F02, F09 et F13, qui travaillent sur les besoins OUVERT.
-- Le nom du fichier le fait exécuter APRÈS R__donnees_demo.sql (Flyway trie les migrations répétables
-- par ordre alphabétique) : les associations de la démo du socle existent donc déjà.
-- Idempotent : chaque INSERT vérifie qu'aucun besoin n'existe déjà pour (association, catégorie, date).
"""
    instructions = []
    for association, categorie, quantite, priorite, jour in lignes:
        instructions.append(
            "INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)\n"
            f"SELECT a.id, c.id, {quantite}, {priorite}, DATE '{jour}', NULL, 'SATISFAIT'\n"
            "FROM association a, categorie_objet c\n"
            f"WHERE a.reference = '{association}' AND c.code = '{categorie}'\n"
            "  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id\n"
            f"                  AND b.date_besoin = DATE '{jour}');"
        )
    return entete + "\n" + "\n".join(instructions) + "\n"


if __name__ == "__main__":
    lignes = generer(random.Random(GRAINE))
    SORTIE.write_text(en_sql(lignes), encoding="utf-8")
    print(f"{len(lignes)} besoins écrits dans {SORTIE}")
