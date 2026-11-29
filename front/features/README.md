# Écrans des features

Un fichier par feature : `fnn-<nom>.js`, qui exporte `afficher(conteneur)`.

```js
// front/features/f03-regroupement.js (exemple de squelette)
import * as api from '../api.js';
import { echapper, tenter, entete } from '../commun.js';

export async function afficher(conteneur) {
  conteneur.innerHTML = entete('F03 — Regroupement géographique', 'Paramètres et résultat du regroupement.');
  const collectes = await tenter(() => api.collectes('A_PLANIFIER'));
  // ... formulaire de paramètres, appel de VOTRE endpoint, affichage du résultat (toujours échapper les textes)
}
```

Puis brancher l'écran dans `registre.js` (`ecran: () => import('./f03-regroupement.js')`).
L'écran apparaît alors dans « Fonctionnalités » avec un bouton « Ouvrir ».
