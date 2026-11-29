# Front

Client web statique (HTML, CSS, JavaScript natif en modules ES), sans étape de build. Il ne communique qu'avec l'API REST : toutes les URL sont dans `api.js`.

| Fichier | Rôle |
|---|---|
| `index.html`, `style.css` | coquille de l'application et styles |
| `app.js` | navigation entre les écrans (`#collectes`, `#lots`, `#feature-f03`…) |
| `api.js` | client de l'API ; chaque feature ajoute ses appels dans le bloc « features » |
| `commun.js` | utilitaires : échappement anti-XSS, tableaux, pastilles de statut, erreurs |
| `ecrans-socle.js` | écrans des données communes (collectes, lots, associations, véhicules, tournées) |
| `ecrans-features.js` | liste des 15 features et ouverture de leurs écrans |
| `features/registre.js` | **le seul fichier partagé à modifier pour brancher l'écran d'une feature** |
| `features/fnn-<module>.js` | écran d'une feature (voir `features/README.md`) |

Le front est embarqué dans le JAR (http://localhost:8080). Pour le servir à part pendant le développement :

```bash
./gradlew bootRun --args='--spring.profiles.active=h2,demo'   # back, depuis la racine du dépôt
python3 -m http.server 8000 -d front                           # front sur http://localhost:8000 (origine autorisée par le CORS)
```
