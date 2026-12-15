// F07 — Affectation des collectes aux équipes (responsable : Sarah METREF).
// Écran : choix d'un jour, affectation par flot de coût minimum (carte colorée par équipe, charge de chaque équipe,
// détail par collecte avec la raison des collectes sans équipe), puis comparaison avec la méthode gloutonne.
// N'appelle le back que par ../api.js. Tous les textes venant de l'API sont échappés.
import * as api from '../api.js';
import { echapper, entete, tableau, tenter } from '../commun.js';

const COULEURS = ['#286e4b', '#1d6fa5', '#b5651d', '#7b4bb3', '#c0392b', '#2a9d8f'];
const JOUR_DEMO = '2026-12-15';

const STYLES = `
  .f07-form { display:flex; gap:12px; align-items:flex-end; flex-wrap:wrap; margin:0 0 20px; }
  .f07-form label { display:flex; flex-direction:column; gap:6px; font-size:12px; color:#68746c; }
  .f07-form select { padding:8px 10px; border:1px solid var(--line); border-radius:8px; background:#fff; font:inherit; min-width:210px; }
  .f07-form button { padding:9px 18px; border:1px solid #286e4b; border-radius:8px; background:#fff; color:#286e4b; font:inherit; font-weight:600; cursor:pointer; }
  .f07-form button.principal { background:#286e4b; color:#fff; }
  .f07-chiffres { display:flex; gap:10px; flex-wrap:wrap; margin:0 0 16px; }
  .f07-chiffre { background:#fff; border:1px solid var(--line); border-radius:10px; padding:10px 14px; font-size:11px; color:#7b867e; }
  .f07-chiffre strong { display:block; font:700 18px Manrope; color:var(--ink); }
  .f07-equipes { display:grid; grid-template-columns:repeat(auto-fit,minmax(220px,1fr)); gap:12px; margin:0 0 16px; }
  .f07-equipe { background:#fff; border:1px solid var(--line); border-left:5px solid; border-radius:10px; padding:12px 14px; font-size:12px; }
  .f07-equipe h3 { font:700 14px Manrope; margin:0 0 6px; }
  .f07-jauge { height:8px; background:#edf1ec; border-radius:4px; margin:6px 0; overflow:hidden; }
  .f07-jauge > div { height:100%; }
  .f07-badge { display:inline-block; padding:2px 8px; margin:2px 4px 2px 0; border-radius:999px; font-size:11px; background:#eef3fa; color:#1d4f7a; }
  .f07-sans { display:inline-block; padding:3px 9px; border-radius:999px; font-size:11px; background:#fff4e6; color:#a86a1d; }
  .f07-carte { height:440px; width:100%; border-radius:10px; z-index:1; margin:0 0 16px; }
  .f07-comparaison { display:grid; grid-template-columns:repeat(2,minmax(0,1fr)); gap:14px; margin:0 0 18px; }
  .f07-bloc { background:#fff; border:1px solid var(--line); border-radius:12px; padding:14px 16px; font-size:12px; }
  .f07-bloc.gagnant { border-color:#9fc9ad; box-shadow:0 0 0 3px #eaf3ec; }
  .f07-bloc h3 { font:700 14px Manrope; margin:0 0 8px; }
`;

const euros = (v) => `${Number(v).toLocaleString('fr-FR', { minimumFractionDigits: 2, maximumFractionDigits: 2 })} €`;
const badges = (competences) => (competences.length
  ? competences.map((c) => `<span class="f07-badge" title="${echapper(c.libelle)}">${echapper(c.libelle)}</span>`).join('')
  : '<small>aucune</small>');
const chiffre = (libelle, valeur) => `<div class="f07-chiffre">${echapper(libelle)}<strong>${echapper(valeur)}</strong></div>`;

export async function afficher(conteneur) {
  conteneur.innerHTML = `<style>${STYLES}</style>` + entete('F07 — Affectation des collectes aux équipes',
    'Chaque collecte est confiée à une équipe qui a les compétences demandées, sans dépasser le nombre de collectes '
    + 'qu\'elle peut faire dans la journée, au moindre coût (kilomètres depuis son dépôt, calculés par F04, et heures de '
    + 'travail). Algorithme : flot de coût minimum, comparé à une méthode gloutonne.');

  const jours = (await tenter(() => api.joursAffectation())) ?? [];
  if (!jours.length) {
    conteneur.insertAdjacentHTML('beforeend', '<div class="empty-card">Aucune collecte à planifier pour le moment.</div>');
    return;
  }
  const choisi = jours.some((j) => j.jour === JOUR_DEMO) ? JOUR_DEMO : jours[jours.length - 1].jour;
  conteneur.insertAdjacentHTML('beforeend', `
    <div class="f07-form">
      <label>Jour <select id="f07-jour">${jours.map((j) => `<option value="${echapper(j.jour)}" ${j.jour === choisi ? 'selected' : ''}>`
        + `${echapper(new Date(`${j.jour}T12:00:00`).toLocaleDateString('fr-FR', { weekday: 'long', day: 'numeric', month: 'long' }))}`
        + ` — ${j.nombreCollectes} collecte(s)</option>`).join('')}</select></label>
      <label>Méthode <select id="f07-methode"><option value="FLOT">Flot de coût minimum</option>
        <option value="GLOUTON">Glouton (comparaison)</option></select></label>
      <button class="principal" id="f07-affecter">Affecter</button>
      <button id="f07-comparer">Comparer flot et glouton</button>
    </div>
    <div class="f07-chiffres" id="f07-chiffres"></div>
    <div class="f07-equipes" id="f07-equipes"></div>
    <div class="f07-carte" id="f07-carte"></div>
    <div id="f07-comparaison"></div>
    <div id="f07-detail"></div>`);

  const carte = L.map('f07-carte').setView([48.86, 2.355], 12);
  L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19, attribution: '&copy; contributeurs OpenStreetMap',
  }).addTo(carte);
  const calque = L.layerGroup().addTo(carte);
  const valeur = (id) => conteneur.querySelector(`#${id}`).value;

  function dessiner(r) {
    const couleur = new Map(r.equipes.map((e, k) => [e.reference, COULEURS[k % COULEURS.length]]));
    conteneur.querySelector('#f07-chiffres').innerHTML =
      chiffre('Collectes affectées', `${r.collectesAffectees} / ${r.nombreCollectes}`)
      + chiffre('Sans équipe', r.collectesSansEquipe)
      + chiffre('Coût total', euros(r.coutTotalEuros))
      + chiffre('Méthode', r.methode === 'FLOT' ? `Flot (${r.iterations} chemins augmentants)` : 'Glouton');
    conteneur.querySelector('#f07-equipes').innerHTML = r.equipes.map((e) => `
      <article class="f07-equipe" style="border-left-color:${couleur.get(e.reference)}">
        <h3>${echapper(e.nom)} <small>(${echapper(e.reference)}, ${e.effectif} pers.)</small></h3>
        ${e.collectesConfiees} / ${e.capacite} collectes · ${euros(e.coutEuros)}
        <div class="f07-jauge"><div style="width:${e.capacite ? (100 * e.collectesConfiees) / e.capacite : 0}%;background:${couleur.get(e.reference)}"></div></div>
        ${badges(e.competences)}
      </article>`).join('');

    calque.clearLayers();
    r.equipes.forEach((e) => L.marker([e.latitudeDepot, e.longitudeDepot])
      .bindPopup(`Dépôt de ${echapper(e.nom)}`).addTo(calque));
    const points = [];
    r.lignes.forEach((l) => {
      const c = l.equipe ? couleur.get(l.equipe) : '#9aa59e';
      const equipe = r.equipes.find((e) => e.reference === l.equipe);
      if (equipe) {
        L.polyline([[equipe.latitudeDepot, equipe.longitudeDepot], [l.latitude, l.longitude]],
          { color: c, weight: 2, opacity: 0.5, dashArray: '4 6' }).addTo(calque);
      }
      L.circleMarker([l.latitude, l.longitude], { radius: 8, color: c, fillColor: c, fillOpacity: l.equipe ? 0.85 : 0.25, weight: 2 })
        .bindPopup(`<strong>${echapper(l.collecte)}</strong> — ${echapper(l.adresse)}<br>`
          + (l.equipe ? `${echapper(l.nomEquipe)} · ${euros(l.coutEuros)}` : `Sans équipe : ${echapper(l.raison)}`))
        .addTo(calque);
      points.push([l.latitude, l.longitude]);
    });
    if (points.length) carte.fitBounds(points, { padding: [30, 30] });

    conteneur.querySelector('#f07-detail').innerHTML = '<h3>Détail par collecte</h3>' + tableau([
      { titre: 'Collecte', valeur: (l) => l.collecte },
      { titre: 'Adresse', valeur: (l) => l.adresse },
      { titre: 'Compétences demandées', valeur: (l) => l.competencesRequises.map((c) => c.libelle).join(', ') || '—' },
      { titre: 'Équipe', valeur: (l) => l.nomEquipe ?? '—' },
      { titre: 'Distance (km)', valeur: (l) => (l.equipe ? l.distanceKm.toFixed(1) : '—') },
      { titre: 'Coût', valeur: (l) => (l.equipe ? euros(l.coutEuros) : '—') },
      { titre: 'Raison', valeur: (l) => l.raison ?? '' },
    ], r.lignes, 'Aucune collecte à planifier ce jour-là.');
    if (r.distancesEstimees) {
      conteneur.querySelector('#f07-detail').insertAdjacentHTML('afterbegin',
        '<p class="f07-sans">Réseau routier de F04 indisponible pour certains trajets : distances estimées à vol d\'oiseau + 30 %.</p>');
    }
  }

  async function affecter() {
    const r = await tenter(() => api.affecterCollectes(valeur('f07-jour'), valeur('f07-methode')));
    if (r) {
      conteneur.querySelector('#f07-comparaison').innerHTML = '';
      dessiner(r);
    }
  }

  async function comparer() {
    const c = await tenter(() => api.comparerAffectations(valeur('f07-jour')));
    if (!c) return;
    dessiner(c.flot);
    const bloc = (r, titre, gagnant) => `<div class="f07-bloc ${gagnant ? 'gagnant' : ''}"><h3>${titre}</h3>
      ${r.collectesAffectees} / ${r.nombreCollectes} collectes affectées · ${euros(r.coutTotalEuros)}<br>
      ${r.lignes.filter((l) => !l.equipe).map((l) => `<span class="f07-sans">${echapper(l.collecte)} : ${echapper(l.raison)}</span>`).join('<br>') || 'Aucune collecte sans équipe.'}</div>`;
    const bilan = c.collectesEnPlus > 0
      ? `Le flot affecte <strong>${c.collectesEnPlus} collecte(s) de plus</strong> que la méthode gloutonne.`
      : `Même nombre de collectes ; le flot coûte ${euros(Math.max(0, c.economieEuros))} de moins.`;
    conteneur.querySelector('#f07-comparaison').innerHTML = `<p>${bilan}</p><div class="f07-comparaison">`
      + bloc(c.flot, 'Flot de coût minimum', true) + bloc(c.glouton, 'Glouton', false) + '</div>';
  }

  conteneur.querySelector('#f07-affecter').addEventListener('click', affecter);
  conteneur.querySelector('#f07-comparer').addEventListener('click', comparer);
  await comparer();
}
