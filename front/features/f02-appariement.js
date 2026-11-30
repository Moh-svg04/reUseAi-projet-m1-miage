// F02 — Correspondance entre lots en stock et besoins ouverts (algorithme hongrois).
// L'écran ne connaît que l'API REST : /appariements pour F02, et l'API du socle pour afficher les noms et les positions.
import * as api from '../api.js';
import { echapper, entete, indexer, pastille, tableau, tenter } from '../commun.js';

let carte = null; // instance Leaflet, recréée à chaque affichage

export async function afficher(conteneur) {
  const plans = (await tenter(() => api.appariements())) ?? [];
  const dernier = plans.at(-1);
  await rendre(conteneur, dernier ? dernier.id : null, plans);
}

async function rendre(conteneur, planId, plans) {
  const [plan, lots, besoins, associations, collectes, categories] = (await tenter(() => Promise.all([
    planId ? api.appariement(planId) : Promise.resolve(null),
    api.lots(), api.besoins(), api.associations(), api.collectes(), api.categories(),
  ]))) ?? [null, [], [], [], [], []];
  const index = {
    lots: indexer(lots), besoins: indexer(besoins), associations: indexer(associations),
    collectes: indexer(collectes), categories: indexer(categories),
  };

  conteneur.innerHTML =
    entete('F02 — Correspondance objets / besoins',
      "L'algorithme hongrois attribue chaque lot en stock (lot entier) au besoin ouvert de même catégorie qui coûte le moins : "
      + 'priorité 50 %, distance 30 %, délai 20 %. Le plan est proposé, puis validé ou annulé.')
    + '<div class="filtres"><button class="btn-primary" data-action="calculer">Calculer un plan</button></div>'
    + (plan ? detailDuPlan(plan, index) : '<div class="empty-card">Aucun plan pour l\'instant : cliquez sur « Calculer un plan ».</div>')
    + historique(plans);

  conteneur.querySelector('[data-action="calculer"]').addEventListener('click', async () => {
    const nouveau = await tenter(() => api.calculerAppariement());
    if (nouveau) await rendre(conteneur, nouveau.id, (await tenter(() => api.appariements())) ?? []);
  });
  conteneur.querySelectorAll('[data-statut]').forEach((bouton) => bouton.addEventListener('click', async () => {
    const modifie = await tenter(() => api.changerStatutAppariement(plan.id, bouton.dataset.statut));
    if (modifie) await rendre(conteneur, plan.id, (await tenter(() => api.appariements())) ?? []);
  }));
  conteneur.querySelectorAll('[data-plan]').forEach((lien) => lien.addEventListener('click', () =>
    rendre(conteneur, Number(lien.dataset.plan), plans)));

  if (plan) dessinerCarte(plan, index);
}

function detailDuPlan(plan, index) {
  const actions = plan.statut === 'PROPOSE'
    ? '<button class="btn-primary" data-statut="VALIDE">Valider le plan</button> '
      + '<button class="run-btn" data-statut="ANNULE">Annuler</button>'
    : '';
  const resume = `<h2>Plan n° ${echapper(plan.id)} ${pastille(plan.statut)}</h2>`
    + `<p class="page-desc">Calculé le ${echapper(new Date(plan.dateCalcul).toLocaleString('fr-FR'))} · `
    + `${plan.affectations.length} affectation(s) · ${plan.lotsNonAttribues.length} lot(s) non attribué(s) · `
    + `coût total ${echapper(plan.coutTotal.toFixed(3))}</p><div class="filtres">${actions}</div>`;

  const affectations = tableau([
    { titre: 'Lot', valeur: (a) => libelleLot(index.lots.get(a.lotId)) },
    { titre: 'Catégorie', valeur: (a) => index.categories.get(index.lots.get(a.lotId)?.categorieId)?.libelle ?? '' },
    { titre: 'Association', valeur: (a) => index.associations.get(index.besoins.get(a.besoinId)?.associationId)?.nom ?? '' },
    { titre: 'Besoin', valeur: (a) => libelleBesoin(index.besoins.get(a.besoinId)) },
    { titre: 'Distance', valeur: (a) => `${a.distanceKm.toFixed(1)} km` },
    { titre: 'Coût', valeur: (a) => a.cout.toFixed(3) },
    { titre: 'Détail (priorité / distance / délai)', valeur: (a) =>
      `${a.criterePriorite.toFixed(2)} / ${a.critereDistance.toFixed(2)} / ${a.critereDelai.toFixed(2)}` },
  ], plan.affectations, 'Aucune affectation dans ce plan.');

  const nonAttribues = plan.lotsNonAttribues.length
    ? '<h2>Lots non attribués</h2><div style="opacity:.55">'
      + tableau([
        { titre: 'Lot', valeur: (id) => libelleLot(index.lots.get(id)) },
        { titre: 'Catégorie', valeur: (id) => index.categories.get(index.lots.get(id)?.categorieId)?.libelle ?? '' },
        { titre: 'Raison', valeur: () => 'aucun besoin ouvert de sa catégorie (ou tous déjà pris)' },
      ], plan.lotsNonAttribues) + '</div>'
    : '';

  return resume + affectations + nonAttribues
    + '<h2>Carte</h2>'
    + '<div id="carte-f02" style="height: 420px; width: 100%; border-radius: 8px; z-index: 1;"></div>';
}

function historique(plans) {
  if (!plans.length) return '';
  return '<h2>Historique des plans</h2>' + tableau([
    { titre: 'Plan', html: (p) => `<button class="run-btn" data-plan="${echapper(p.id)}">n° ${echapper(p.id)}</button>` },
    { titre: 'Calculé le', valeur: (p) => new Date(p.dateCalcul).toLocaleString('fr-FR') },
    { titre: 'Statut', html: (p) => pastille(p.statut) },
    { titre: 'Affectations', valeur: (p) => p.affectations.length },
    { titre: 'Coût total', valeur: (p) => p.coutTotal.toFixed(3) },
  ], [...plans].reverse());
}

const libelleLot = (lot) => (lot ? `${lot.reference} — ${lot.titre} (×${lot.quantite})` : '');

const libelleBesoin = (besoin) => {
  if (!besoin) return '';
  const limite = besoin.dateLimite ? `, avant le ${new Date(besoin.dateLimite).toLocaleDateString('fr-FR')}` : '';
  return `${besoin.quantite} demandé(s), priorité ${besoin.priorite}${limite}`;
};

/** Lots (vert, ou gris s'ils sont non attribués), associations (bleu) et un trait pour chaque affectation. */
function dessinerCarte(plan, index) {
  const zone = document.getElementById('carte-f02');
  if (typeof L === 'undefined') {
    zone.outerHTML = '<div class="empty-card">Carte indisponible (pas de connexion internet pour charger Leaflet).</div>';
    return;
  }
  if (carte) carte.remove();
  carte = L.map(zone).setView([48.8566, 2.3522], 12);
  L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', { maxZoom: 19, attribution: '&copy; OpenStreetMap' }).addTo(carte);

  const points = [];
  const positionDuLot = (lotId) => index.collectes.get(index.lots.get(lotId)?.collecteId)?.adresse;
  const marquer = (adresse, couleur, popup) => {
    if (!adresse) return null;
    const position = [adresse.latitude, adresse.longitude];
    points.push(position);
    L.circleMarker(position, { radius: 7, color: couleur, fillColor: couleur, fillOpacity: 0.85 }).bindPopup(popup).addTo(carte);
    return position;
  };

  plan.affectations.forEach((a) => {
    const lot = index.lots.get(a.lotId);
    const association = index.associations.get(index.besoins.get(a.besoinId)?.associationId);
    const depart = marquer(positionDuLot(a.lotId), '#2d6a4f', `<strong>${echapper(libelleLot(lot))}</strong>`);
    const arrivee = marquer(association?.adresse, '#1d3557', `<strong>${echapper(association?.nom)}</strong>`);
    if (depart && arrivee) {
      L.polyline([depart, arrivee], { color: '#457b9d', weight: 3, dashArray: '6 6' })
        .bindTooltip(`${echapper(lot?.reference)} → ${echapper(association?.nom)} · ${a.distanceKm.toFixed(1)} km`)
        .addTo(carte);
    }
  });
  plan.lotsNonAttribues.forEach((lotId) =>
    marquer(positionDuLot(lotId), '#9aa5a0', `<strong>${echapper(libelleLot(index.lots.get(lotId)))}</strong><br>non attribué`));

  if (points.length) carte.fitBounds(points, { padding: [30, 30] });
}
