// F01 — Prévision de la demande par zone (responsable : Mohamed GUEYE).
// Écran : choix d'une zone et d'un horizon, puis prévision par catégorie, comparée à une règle simple.
// N'appelle le back que par ../api.js. Tous les textes venant de l'API sont échappés.
import * as api from '../api.js';
import { echapper, entete, indexer, tenter } from '../commun.js';

const HORIZON_PAR_DEFAUT = 4;
const HORIZON_MAX = 12; // identique à PrevoirDemande.HORIZON_MAX côté back

const LIBELLES_METHODE = {
  REGRESSION: { texte: 'Régression', aide: 'Tendance + saisonnalité apprises sur l’historique de la zone' },
  BASELINE: { texte: 'Règle simple', aide: 'Historique trop court (moins de 12 semaines) : moyenne des 4 dernières semaines' },
  REPLI_AUTRES_ZONES: { texte: 'Autres zones', aide: 'Zone sans historique : moyenne des prévisions des autres zones' },
};

const nombre = (valeur) => valeur.toLocaleString('fr-FR', { maximumFractionDigits: 1, minimumFractionDigits: 1 });
const erreur = (valeur) => valeur.toLocaleString('fr-FR', { maximumFractionDigits: 2, minimumFractionDigits: 2 });
const dateCourte = (iso) => { const [, mois, jour] = iso.split('-'); return `${jour}/${mois}`; };
const total = (prevision) => prevision.semaines.reduce((somme, s) => somme + s.quantite, 0);

const STYLES = `
  .f01-form { display:flex; gap:14px; align-items:flex-end; flex-wrap:wrap; margin:0 0 20px; }
  .f01-form label { display:flex; flex-direction:column; gap:6px; font-size:12px; color:#68746c; }
  .f01-form select { padding:8px 10px; border:1px solid var(--line); border-radius:8px; background:#fff; font:inherit; min-width:160px; }
  .f01-form button { padding:9px 18px; border:0; border-radius:8px; background:#286e4b; color:#fff; font:inherit; font-weight:600; cursor:pointer; }
  .f01-note { font-size:12px; color:#68746c; margin:6px 0 18px; }
  .f01-priorites { display:grid; gap:8px; margin:0 0 26px; }
  .f01-barre { display:grid; grid-template-columns:170px 1fr 70px; gap:12px; align-items:center; font-size:12px; }
  .f01-barre .piste { background:#eef2ee; border-radius:6px; height:14px; overflow:hidden; }
  .f01-barre .plein { background:#52b788; height:100%; border-radius:6px; }
  .f01-barre strong { text-align:right; }
  .f01-methode { display:inline-block; padding:3px 9px; border-radius:999px; font-size:11px; font-weight:600; background:#eef3fa; color:#2f5a8a; }
  .f01-methode.BASELINE { background:#fff4e6; color:#a86a1d; }
  .f01-methode.REPLI_AUTRES_ZONES { background:#f3eefa; color:#6a4a9b; }
  .f01-fiable { color:#286e4b; font-weight:600; }
  .f01-simple { color:#a86a1d; }
`;

export async function afficher(conteneur) {
  const donnees = await tenter(() => Promise.all([api.zones(), api.categories()]));
  if (!donnees) return;
  const [zones, categories] = donnees;
  const optionsZones = zones.map((z) => `<option value="${z.id}">${echapper(z.nom)}</option>`).join('');
  const optionsHorizon = Array.from({ length: HORIZON_MAX }, (_, i) => i + 1)
    .map((h) => `<option value="${h}" ${h === HORIZON_PAR_DEFAUT ? 'selected' : ''}>${h} semaine${h > 1 ? 's' : ''}</option>`)
    .join('');

  conteneur.innerHTML = `<style>${STYLES}</style>` +
    entete('F01 — Prévision de la demande par zone',
      'Quelles catégories d’objets seront demandées dans une zone ces prochaines semaines ? '
      + 'Calcul par régression (tendance et saisonnalité), comparé à une règle simple (moyenne des 4 dernières semaines).') +
    `<form class="f01-form" id="f01-form">
       <label>Zone <select id="f01-zone">${optionsZones}</select></label>
       <label>Horizon <select id="f01-horizon">${optionsHorizon}</select></label>
       <button type="submit">Prévoir</button>
     </form>
     <div id="f01-resultat"></div>`;

  const lancer = async () => {
    const zoneId = conteneur.querySelector('#f01-zone').value;
    const horizon = conteneur.querySelector('#f01-horizon').value;
    const reponse = await tenter(() => api.previsions(zoneId, horizon));
    if (reponse) afficherResultat(conteneur.querySelector('#f01-resultat'), reponse, indexer(categories));
  };
  conteneur.querySelector('#f01-form').addEventListener('submit', (evenement) => { evenement.preventDefault(); lancer(); });
  lancer();
}

function afficherResultat(zone, reponse, parCategorie) {
  const previsions = reponse.previsions;
  if (!previsions.length) {
    zone.innerHTML = '<div class="empty-card">Aucun historique de besoins : impossible de prévoir.</div>';
    return;
  }
  const libelle = (p) => parCategorie.get(p.categorieId)?.libelle ?? `Catégorie ${p.categorieId}`;
  const triees = [...previsions].sort((a, b) => total(b) - total(a));
  const maximum = total(triees[0]) || 1;
  const semaines = previsions[0].semaines.map((s) => s.lundi);
  const repli = previsions.every((p) => p.methode === 'REPLI_AUTRES_ZONES');

  const barres = triees.map((p) => `
    <div class="f01-barre">
      <span>${echapper(libelle(p))}</span>
      <div class="piste"><div class="plein" style="width:${Math.round((100 * total(p)) / maximum)}%"></div></div>
      <strong>${nombre(total(p))}</strong>
    </div>`).join('');

  const lignes = triees.map((p) => {
    const methode = LIBELLES_METHODE[p.methode] ?? { texte: p.methode, aide: '' };
    const cellules = p.semaines.map((s) => `<td>${nombre(s.quantite)}</td>`).join('');
    return `<tr>
      <td>${echapper(libelle(p))}</td>
      <td><span class="f01-methode ${echapper(p.methode)}" title="${echapper(methode.aide)}">${echapper(methode.texte)}</span></td>
      ${cellules}
      <td><strong>${nombre(total(p))}</strong></td>
      <td>${fiabilite(p.evaluation)}</td>
    </tr>`;
  }).join('');

  zone.innerHTML = `
    ${repli ? '<p class="f01-note">Cette zone n’a encore aucun historique : les valeurs sont la moyenne des prévisions des autres zones.</p>' : ''}
    <div class="section-heading"><div><p class="eyebrow">À COLLECTER EN PRIORITÉ</p>
      <h2>Demande totale prévue sur ${semaines.length} semaine${semaines.length > 1 ? 's' : ''}</h2></div></div>
    <div class="f01-priorites">${barres}</div>
    <div class="section-heading"><div><h2>Détail par semaine</h2></div></div>
    <table class="data-table">
      <thead><tr><th>Catégorie</th><th>Méthode</th>${semaines.map((l) => `<th>Sem. du ${dateCourte(l)}</th>`).join('')}<th>Total</th><th>Fiabilité</th></tr></thead>
      <tbody>${lignes}</tbody>
    </table>
    <p class="f01-note">Fiabilité : erreur moyenne (MAE, en objets par semaine) du modèle et de la règle simple, mesurée sur les
      semaines les plus récentes de l’historique, que le modèle n’a pas vues pendant son apprentissage.</p>`;
}

function fiabilite(evaluation) {
  if (!evaluation) return '<span class="f01-simple">non évaluée</span>';
  const comparaison = `${erreur(evaluation.maeModele)} contre ${erreur(evaluation.maeBaseline)}`;
  return evaluation.modeleMeilleurQueBaseline
    ? `<span class="f01-fiable" title="Erreur du modèle contre erreur de la règle simple">✓ Modèle plus précis (${comparaison})</span>`
    : `<span class="f01-simple" title="Erreur du modèle contre erreur de la règle simple">≈ Règle simple aussi précise (${comparaison})</span>`;
}
