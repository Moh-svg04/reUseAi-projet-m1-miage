// F04 — Plus court itinéraire entre deux lieux (Dijkstra / A*) sur le réseau routier OpenStreetMap.
// N'appelle le back que via ../api.js. Carte : Leaflet (chargé par index.html), fond OpenStreetMap.
import * as api from '../api.js';
import { echapper, entete, tableau, tenter } from '../commun.js';

const TYPES = { DEPOT: 'Dépôts', COLLECTE: 'Collectes', ASSOCIATION: 'Associations' };
const COULEURS = { DEPOT: '#1d3557', COLLECTE: '#2d6a4f', ASSOCIATION: '#9d4edd' };

const options = (lieux, choisi) => Object.entries(TYPES).map(([type, libelle]) => {
  const groupe = lieux.filter((l) => l.type === type)
    .map((l) => `<option value="${echapper(l.reference)}" ${l.reference === choisi ? 'selected' : ''}>`
      + `${echapper(l.reference)} — ${echapper(l.nom)}</option>`).join('');
  return groupe ? `<optgroup label="${libelle}">${groupe}</optgroup>` : '';
}).join('');

const carteStat = (libelle, valeur, detail = '') =>
  `<article class="stat-card"><p>${echapper(libelle)}</p><strong>${echapper(valeur)}</strong><small>${echapper(detail)}</small></article>`;

export async function afficher(conteneur) {
  conteneur.innerHTML = entete('F04 — Plus court itinéraire',
    'Trajet routier le plus court (ou le plus rapide) entre un dépôt, une collecte et une association, '
    + 'calculé par Dijkstra ou A* sur le réseau routier de Paris issu d\'OpenStreetMap.');

  const [reseau, lieux] = (await tenter(() => Promise.all([api.reseauRoutier(), api.lieuxItineraire()]))) ?? [null, []];
  if (!reseau) return;
  if (!reseau.charge) {
    conteneur.insertAdjacentHTML('beforeend', `<div class="empty-card">Le réseau routier n'est pas encore importé.
      Lancer <code>python3 outils/f04-reseau-routier/importer_reseau_osm.py</code>, puis redémarrer l'application
      avec le profil <code>demo</code>.</div>`);
    return;
  }

  const premierDepot = lieux.find((l) => l.type === 'DEPOT')?.reference;
  const premiereCollecte = lieux.find((l) => l.type === 'COLLECTE')?.reference;
  conteneur.insertAdjacentHTML('beforeend', `
    <p class="filtres">Réseau chargé : ${reseau.nombreNoeuds} carrefours, ${reseau.nombreTroncons} tronçons orientés.</p>
    <div class="filtres" style="display:flex;flex-wrap:wrap;gap:12px;align-items:end">
      <label>Départ <select id="f04-depart">${options(lieux, premierDepot)}</select></label>
      <label>Arrivée <select id="f04-arrivee">${options(lieux, premiereCollecte)}</select></label>
      <label>Critère <select id="f04-critere">
        <option value="DISTANCE">plus court (distance)</option><option value="DUREE">plus rapide (durée)</option></select></label>
      <label>Algorithme <select id="f04-algorithme">
        <option value="DIJKSTRA">Dijkstra</option><option value="A_ETOILE">A*</option></select></label>
      <a class="run-btn" href="#" id="f04-calculer">Calculer ↗</a>
      <a class="run-btn" href="#" id="f04-comparer">Comparer Dijkstra et A*</a>
    </div>
    <div class="stats" id="f04-resultat"></div>
    <div id="f04-carte" style="height:520px;width:100%;border-radius:8px;z-index:1;margin-top:12px"></div>
    <div id="f04-comparaison" style="margin-top:12px"></div>`);

  const carte = L.map('f04-carte').setView([48.8566, 2.3522], 12);
  L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19, attribution: '&copy; contributeurs OpenStreetMap',
  }).addTo(carte);
  lieux.forEach((l) => L.circleMarker([l.latitude, l.longitude],
    { radius: 5, color: COULEURS[l.type], fillColor: COULEURS[l.type], fillOpacity: 0.5 })
    .bindPopup(`<strong>${echapper(l.reference)}</strong><br>${echapper(l.nom)}`).addTo(carte));
  const calque = L.layerGroup().addTo(carte);

  const valeur = (id) => conteneur.querySelector(`#${id}`).value;
  const parametres = () => [valeur('f04-depart'), valeur('f04-arrivee'), valeur('f04-critere')];

  async function calculer() {
    const [depart, arrivee, critere] = parametres();
    const resultat = await tenter(() => api.itineraire(depart, arrivee, critere, valeur('f04-algorithme')));
    if (!resultat) return;
    conteneur.querySelector('#f04-resultat').innerHTML =
      carteStat('Distance', `${resultat.distanceKm.toFixed(2)} km`, `dont accès ${resultat.accesDepartM + resultat.accesArriveeM} m`)
      + carteStat('Durée estimée', `${resultat.dureeMin} min`, 'vitesses autorisées')
      + carteStat('Tronçons parcourus', resultat.nombreTroncons, `${resultat.depart.reference} → ${resultat.arrivee.reference}`)
      + carteStat('Nœuds explorés', resultat.noeudsExplores, resultat.algorithme === 'A_ETOILE' ? 'A*' : 'Dijkstra');
    calque.clearLayers();
    const points = resultat.trace.map((p) => [p.latitude, p.longitude]);
    const ligne = L.polyline(points, { color: '#e63946', weight: 5, opacity: 0.85 }).addTo(calque);
    L.marker(points[0]).bindPopup(`Départ : ${echapper(resultat.depart.reference)}`).addTo(calque);
    L.marker(points[points.length - 1]).bindPopup(`Arrivée : ${echapper(resultat.arrivee.reference)}`).addTo(calque);
    carte.fitBounds(ligne.getBounds(), { padding: [30, 30] });
  }

  async function comparer() {
    const [depart, arrivee, critere] = parametres();
    const resultats = await tenter(() => Promise.all(
      ['DIJKSTRA', 'A_ETOILE'].map((algorithme) => api.itineraire(depart, arrivee, critere, algorithme))));
    if (!resultats) return;
    conteneur.querySelector('#f04-comparaison').innerHTML = tableau([
      { titre: 'Algorithme', valeur: (r) => (r.algorithme === 'A_ETOILE' ? 'A*' : 'Dijkstra') },
      { titre: 'Distance (km)', valeur: (r) => r.distanceKm.toFixed(3) },
      { titre: 'Durée (min)', valeur: (r) => r.dureeMin },
      { titre: 'Nœuds explorés', valeur: (r) => r.noeudsExplores },
    ], resultats);
  }

  conteneur.querySelector('#f04-calculer').addEventListener('click', (e) => { e.preventDefault(); calculer(); });
  conteneur.querySelector('#f04-comparer').addEventListener('click', (e) => { e.preventDefault(); comparer(); });
  await calculer();
}
