# F04 — Import du réseau routier OpenStreetMap

Génère `src/main/resources/db/demo/R__demo_f04_itineraire.sql` (carrefours et tronçons orientés de Paris),
chargé par Flyway avec le profil `demo`.

```bash
# depuis la racine du dépôt, Python 3.10+, aucune bibliothèque à installer, connexion Internet nécessaire
python3 outils/f04-reseau-routier/importer_reseau_osm.py                    # grands axes (par défaut)
python3 outils/f04-reseau-routier/importer_reseau_osm.py --detail complet   # + rues résidentielles (plus gros)
```

- L'export brut d'Overpass est gardé dans `donnees/` (ignoré par Git) ; `--depuis <fichier>` le relit sans
  rappeler l'API.
- Le SQL vide puis remplit les deux tables de F04 : relancer le script remplace le réseau.
- Les tests n'utilisent pas ces données (ils construisent leurs propres petits graphes) : le build passe même si
  l'import n'a pas été fait. Sans import, l'écran F04 affiche comment le lancer, et l'API répond 409.

Données © contributeurs OpenStreetMap, licence ODbL.
