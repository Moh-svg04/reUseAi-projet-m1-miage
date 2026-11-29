// Point d'entrée du front : navigation entre les écrans. Aucune donnée n'est codée en dur : tout vient de l'API.
import * as api from './api.js';
import { $, tenter } from './commun.js';
import { ECRANS_SOCLE } from './ecrans-socle.js';
import { ecranFeatures, ouvrirFeature } from './ecrans-features.js';

const ECRANS = { ...ECRANS_SOCLE, features: ecranFeatures };
const TITRES = {
  accueil: "Vue d'ensemble", collectes: 'Collectes', lots: "Lots d'objets", associations: 'Associations',
  flotte: 'Véhicules et équipes', tournees: 'Tournées', features: 'Fonctionnalités', carte: 'Carte',
};

async function afficher(vue) {
  const conteneur = $('#contenu');
  document.querySelectorAll('.nav-item').forEach((b) => b.classList.toggle('active', b.dataset.vue === vue));
  if (vue.startsWith('feature-')) {
    $('#titre-page').textContent = vue.slice('feature-'.length).toUpperCase();
    await ouvrirFeature(vue.slice('feature-'.length).toUpperCase(), conteneur);
    return;
  }
  $('#titre-page').textContent = TITRES[vue] ?? TITRES.accueil;
  await (ECRANS[vue] ?? ECRANS.accueil)(conteneur);
}

const vueCourante = () => location.hash.slice(1) || 'accueil';

document.querySelectorAll('.nav-item').forEach((b) => b.addEventListener('click', () => { location.hash = b.dataset.vue; }));
$('#actualiser').addEventListener('click', () => afficher(vueCourante()));
window.addEventListener('hashchange', () => afficher(vueCourante()));

tenter(async () => {
  const info = await api.info();
  $('#version').textContent = `v${info.version}`;
  $('#etat-api-texte').textContent = 'API connectée';
  return true;
}).then((ok) => {
  if (ok === undefined) { $('#etat-api').classList.add('hors-ligne'); $('#etat-api-texte').textContent = 'API injoignable'; }
});
afficher(vueCourante());
