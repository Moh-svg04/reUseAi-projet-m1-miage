// F08 — Planification des collectes avec créneaux horaires (responsable : Mohamed GUEYE).
// Écran : choix d'un jour, planning proposé par la recherche (une frise horaire par équipe), collectes non
// planifiées avec leur raison, comparaison avec la méthode simple, puis validation ou annulation.
// N'appelle le back que par ../api.js. Tous les textes venant de l'API sont échappés.
import * as api from '../api.js';
import { echapper, entete, indexer, pastille, tableau, tenter } from '../commun.js';

const DEBUT_FRISE = 7 * 60;  // 7 h
const FIN_FRISE = 19 * 60;   // 19 h

const STYLES = `
  .f08-form { display:flex; gap:12px; align-items:flex-end; flex-wrap:wrap; margin:0 0 20px; }
  .f08-form label { display:flex; flex-direction:column; gap:6px; font-size:12px; color:#68746c; }
  .f08-form select { padding:8px 10px; border:1px solid var(--line); border-radius:8px; background:#fff; font:inherit; min-width:230px; }
  .f08-form .principal { padding:9px 18px; border:0; border-radius:8px; background:#286e4b; color:#fff; font:inherit; font-weight:600; cursor:pointer; }
  .f08-chiffres { display:flex; gap:10px; flex-wrap:wrap; margin:0 0 16px; }
  .f08-chiffre { background:#fff; border:1px solid var(--line); border-radius:10px; padding:10px 14px; font-size:11px; color:#7b867e; }
  .f08-chiffre strong { display:block; font:700 18px Manrope; color:var(--ink); }
  .f08-frise { background:#fff; border:1px solid var(--line); border-radius:12px; padding:14px 16px 8px; margin:0 0 18px; }
  .f08-axe, .f08-ligne { display:grid; grid-template-columns:120px 1fr; gap:10px; align-items:center; }
  .f08-axe .graduations { position:relative; height:16px; font-size:10px; color:#9aa59d; }
  .f08-axe .graduations span { position:absolute; transform:translateX(-50%); }
  .f08-ligne { margin:0 0 10px; }
  .f08-ligne .nom { font-size:12px; font-weight:600; }
  .f08-ligne .nom small { display:block; font-weight:400; color:#8a958d; }
  .f08-piste { position:relative; height:34px; background:repeating-linear-gradient(90deg,#f6f8f5 0,#f6f8f5 calc(100%/12 - 1px),#e9ede8 calc(100%/12 - 1px),#e9ede8 calc(100%/12)); border-radius:7px; }
  .f08-piste > div { position:absolute; top:0; height:100%; }
  .f08-creneau { background:rgba(82,183,136,.13); border:1px dashed #9fc9ad; border-radius:6px; }
  .f08-trajet { top:15px !important; height:4px !important; background:#b9c4bc; border-radius:2px; }
  .f08-attente { top:15px !important; height:4px !important; background:repeating-linear-gradient(90deg,#d9a35c 0,#d9a35c 4px,transparent 4px,transparent 7px); }
  .f08-service { background:#286e4b; color:#fff; border-radius:6px; font-size:10px; font-weight:600; display:flex; align-items:center; justify-content:center; overflow:hidden; white-space:nowrap; }
  .f08-legende { display:flex; gap:16px; flex-wrap:wrap; font-size:11px; color:#7b867e; margin:4px 0 6px; }
  .f08-legende i { display:inline-block; width:18px; height:9px; border-radius:3px; margin-right:6px; vertical-align:middle; }
  .f08-comparaison { display:grid; grid-template-columns:repeat(2,minmax(0,1fr)); gap:14px; margin:0 0 18px; }
  .f08-carte { background:#fff; border:1px solid var(--line); border-radius:12px; padding:14px 16px; font-size:12px; }
  .f08-carte h3 { font:700 14px Manrope; margin:0 0 8px; }
  .f08-carte.gagnante { border-color:#9fc9ad; box-shadow:0 0 0 3px #eaf3ec; }
  .f08-carte dl { display:grid; grid-template-columns:auto 1fr; gap:4px 12px; margin:0; }
  .f08-carte dt { color:#7b867e; } .f08-carte dd { margin:0; font-weight:600; }
  .f08-raison { display:inline-block; padding:3px 9px; border-radius:999px; font-size:11px; background:#fff4e6; color:#a86a1d; }
  .f08-raison.CRENEAU_TROP_COURT, .f08-raison.HORS_HORAIRES_EQUIPES { background:#f6e9e9; color:#9b4b4b; }
  .f08-note { font-size:12px; color:#68746c; margin:0 0 14px; }
  .f08-historique a { cursor:pointer; color:#286e4b; text-decoration:underline; }
  @media (max-width:900px) { .f08-comparaison { grid-template-columns:1fr; } }
`;

const RAISONS = {
  CRENEAU_TROP_COURT: 'Créneau trop court pour la durée de service : rappeler le donateur pour l’élargir.',
  HORS_HORAIRES_EQUIPES: 'Aucune équipe ne travaille à cette heure-là (trajet depuis le dépôt compris).',
  CONFLIT: 'Faisable seule, mais pas avec les autres collectes : il manque une équipe ce jour-là.',
};

const minutes = (heure) => { const [h, m] = String(heure).split(':').map(Number); return h * 60 + m; };
const hhmm = (heure) => String(heure).slice(0, 5).replace(':', ' h ');
const dateLongue = (iso) => new Date(`${iso}T12:00:00`).toLocaleDateString('fr-FR', { weekday: 'long', day: 'numeric', month: 'long' });
const pourcent = (minute) => `${(100 * (Math.min(Math.max(minute, DEBUT_FRISE), FIN_FRISE) - DEBUT_FRISE)) / (FIN_FRISE - DEBUT_FRISE)}%`;
const largeur = (debut, fin) =>
  `${(100 * (Math.min(fin, FIN_FRISE) - Math.max(debut, DEBUT_FRISE))) / (FIN_FRISE - DEBUT_FRISE)}%`;

export async function afficher(conteneur) {
  const donnees = await tenter(() => Promise.all([api.collectes(), api.equipes(), api.planifications()]));
  if (!donnees) {
    conteneur.innerHTML = entete('F08 — Planification des collectes', 'Le serveur ne répond pas.');
    return;
  }
  const [collectes, equipes, plannings] = donnees;
  const etat = {
    conteneur,
    collectes: indexer(collectes),
    equipes: indexer(equipes),
    jours: joursAPlanifier(collectes),
    plannings,
    jour: null,
    planning: plannings.at(-1) ?? null,
    comparaison: null,
  };
  etat.jour = etat.planning?.jour ?? etat.jours[0]?.jour ?? null;
  rendre(etat);
}

/** Jours qui ont au moins une collecte à planifier, avec leur nombre, du plus proche au plus lointain. */
function joursAPlanifier(collectes) {
  const parJour = new Map();
  collectes.filter((c) => c.statut === 'A_PLANIFIER')
    .forEach((c) => parJour.set(c.dateCollecte, (parJour.get(c.dateCollecte) ?? 0) + 1));
  return [...parJour.entries()].sort(([a], [b]) => a.localeCompare(b)).map(([jour, nombre]) => ({ jour, nombre }));
}

function rendre(etat) {
  const { conteneur, planning, comparaison } = etat;
  conteneur.innerHTML = `<style>${STYLES}</style>`
    + entete('F08 — Planification des collectes',
      'Pour un jour donné, Revive décide quelle équipe fait quelle collecte, et à quelle heure, en respectant le créneau '
      + 'de chaque donateur, la durée de service, les horaires des équipes et le trajet entre deux adresses. '
      + 'La recherche place d’abord la collecte la plus contrainte, abandonne les pistes sans issue, et garde le meilleur planning.')
    + formulaire(etat)
    + (comparaison ? vueComparaison(comparaison, etat) : '')
    + (planning ? vuePlanning(planning, etat) : '<div class="empty-card">Aucun planning pour l’instant : choisissez un jour et cliquez sur « Planifier ».</div>')
    + historique(etat);
  brancher(etat);
}

function formulaire(etat) {
  const options = etat.jours.map(({ jour, nombre }) =>
    `<option value="${echapper(jour)}" ${jour === etat.jour ? 'selected' : ''}>${echapper(dateLongue(jour))} — ${nombre} collecte${nombre > 1 ? 's' : ''}</option>`);
  if (etat.jour && !etat.jours.some((j) => j.jour === etat.jour)) {
    options.unshift(`<option value="${echapper(etat.jour)}" selected>${echapper(dateLongue(etat.jour))} — plus rien à planifier</option>`);
  }
  if (!options.length) return '<div class="empty-card">Aucune collecte à planifier.</div>';
  return `<div class="f08-form">
      <label>Jour<select data-champ="jour">${options.join('')}</select></label>
      <button class="principal" data-action="planifier">Planifier</button>
      <button class="run-btn" data-action="comparer">Comparer avec la méthode simple</button>
    </div>`;
}

function vuePlanning(planning, etat) {
  const r = planning;
  const total = r.nombrePlanifiees + r.nonPlanifiees.length;
  const actions = r.statut === 'PROPOSE'
    ? '<button class="btn-primary" data-statut="VALIDE">Valider : créer les tournées</button> <button class="run-btn" data-statut="ANNULE">Annuler</button>'
    : '';
  const recherche = r.methode === 'RECHERCHE'
    ? (r.complete ? 'meilleur planning possible (tous les cas utiles ont été examinés)'
      : 'limite de temps atteinte : meilleur planning trouvé, sans garantie d’être optimal')
    : 'méthode simple (glouton)';
  return `<h2>Planning n° ${echapper(r.id)} du ${echapper(dateLongue(r.jour))} ${pastille(r.statut)}</h2>
    <p class="f08-note">${echapper(recherche)}.</p>
    <div class="f08-chiffres">
      ${chiffre('Collectes placées', `${r.nombrePlanifiees} / ${total}`)}
      ${chiffre('Trajet total', `${r.trajetTotalMin} min`)}
      ${chiffre('Temps de calcul', `${r.dureeCalculMs} ms`)}
      ${chiffre('Pistes examinées', r.noeudsExplores.toLocaleString('fr-FR'))}
    </div>
    <div class="filtres">${actions}</div>
    ${frise(r, etat)}
    <h3>Détail des passages</h3>
    ${tableauPassages(r, etat)}
    <h3>Collectes non planifiées</h3>
    ${tableau([
      { titre: 'Collecte', valeur: (n) => etat.collectes.get(n.collecteId)?.reference ?? n.collecteId },
      { titre: 'Adresse', valeur: (n) => etat.collectes.get(n.collecteId)?.adresse?.rue ?? '' },
      { titre: 'Créneau', valeur: (n) => creneau(etat.collectes.get(n.collecteId)) },
      { titre: 'Raison', html: (n) => `<span class="f08-raison ${echapper(n.raison)}">${echapper(n.libelle)}</span>` },
      { titre: 'Que faire ?', valeur: (n) => RAISONS[n.raison] ?? '' },
    ], r.nonPlanifiees, 'Toutes les collectes du jour ont trouvé une place.')}`;
}

function chiffre(libelle, valeur) {
  return `<div class="f08-chiffre">${echapper(libelle)}<strong>${echapper(valeur)}</strong></div>`;
}

const creneau = (c) => (c ? `${hhmm(c.creneauDebut)} – ${hhmm(c.creneauFin)} (${c.dureeServiceMin} min)` : '');

function tableauPassages(planning, etat) {
  const lignes = [...planning.passages].sort((a, b) => a.equipeId - b.equipeId || a.ordre - b.ordre);
  return tableau([
    { titre: 'Équipe', valeur: (p) => etat.equipes.get(p.equipeId)?.nom ?? p.equipeId },
    { titre: 'N°', valeur: (p) => p.ordre },
    { titre: 'Collecte', valeur: (p) => etat.collectes.get(p.collecteId)?.reference ?? p.collecteId },
    { titre: 'Adresse', valeur: (p) => etat.collectes.get(p.collecteId)?.adresse?.rue ?? '' },
    { titre: 'Créneau du donateur', valeur: (p) => creneau(etat.collectes.get(p.collecteId)) },
    { titre: 'Arrivée', valeur: (p) => hhmm(p.arrivee) },
    { titre: 'Service', valeur: (p) => `${hhmm(p.debut)} – ${hhmm(p.fin)}` },
  ], lignes, 'Aucune collecte placée.');
}

/** Une ligne par équipe utilisée : créneaux en fond, trajets en gris, attentes en pointillés, services en vert. */
function frise(planning, etat) {
  const parEquipe = new Map();
  planning.passages.forEach((p) => parEquipe.set(p.equipeId, [...(parEquipe.get(p.equipeId) ?? []), p]));
  if (!parEquipe.size) return '';
  const graduations = [];
  for (let h = DEBUT_FRISE / 60; h <= FIN_FRISE / 60; h += 1) {
    graduations.push(`<span style="left:${pourcent(h * 60)}">${h} h</span>`);
  }
  const lignes = [...parEquipe.entries()].sort(([a], [b]) => a - b).map(([equipeId, passages]) => {
    const equipe = etat.equipes.get(equipeId);
    const blocs = [];
    let finPrecedente = null;
    passages.sort((a, b) => a.ordre - b.ordre).forEach((p) => {
      const collecte = etat.collectes.get(p.collecteId);
      const arrivee = minutes(p.arrivee);
      const debut = minutes(p.debut);
      const fin = minutes(p.fin);
      if (collecte) {
        const [o, f] = [minutes(collecte.creneauDebut), minutes(collecte.creneauFin)];
        blocs.push(`<div class="f08-creneau" style="left:${pourcent(o)};width:${largeur(o, f)}" title="Créneau ${echapper(creneau(collecte))}"></div>`);
      }
      if (finPrecedente !== null && arrivee > finPrecedente) {
        blocs.push(`<div class="f08-trajet" style="left:${pourcent(finPrecedente)};width:${largeur(finPrecedente, arrivee)}" title="Trajet"></div>`);
      }
      if (debut > arrivee) {
        blocs.push(`<div class="f08-attente" style="left:${pourcent(arrivee)};width:${largeur(arrivee, debut)}" title="Attente de l’ouverture du créneau"></div>`);
      }
      const reference = collecte?.reference?.replace('COL-', '') ?? p.collecteId;
      blocs.push(`<div class="f08-service" style="left:${pourcent(debut)};width:${largeur(debut, fin)}" `
        + `title="${echapper(`${collecte?.reference ?? ''} · ${collecte?.adresse?.rue ?? ''} · ${hhmm(p.debut)} – ${hhmm(p.fin)}`)}">${echapper(reference)}</div>`);
      finPrecedente = fin;
    });
    return `<div class="f08-ligne"><div class="nom">${echapper(equipe?.nom ?? `Équipe ${equipeId}`)}`
      + `<small>${passages.length} collecte${passages.length > 1 ? 's' : ''}</small></div><div class="f08-piste">${blocs.join('')}</div></div>`;
  });
  return `<div class="f08-frise">
      <div class="f08-axe"><div></div><div class="graduations">${graduations.join('')}</div></div>
      ${lignes.join('')}
      <div class="f08-legende">
        <span><i style="background:#286e4b"></i>service</span>
        <span><i style="background:rgba(82,183,136,.13);border:1px dashed #9fc9ad"></i>créneau du donateur</span>
        <span><i style="background:#b9c4bc;height:4px"></i>trajet</span>
        <span><i style="background:repeating-linear-gradient(90deg,#d9a35c 0,#d9a35c 4px,transparent 4px,transparent 7px);height:4px"></i>attente</span>
      </div>
    </div>`;
}

function vueComparaison(comparaison, etat) {
  const { glouton, recherche } = comparaison;
  const ecart = recherche.nombrePlanifiees - glouton.nombrePlanifiees;
  const gainTrajet = glouton.trajetTotalMin - recherche.trajetTotalMin;
  const conclusion = ecart > 0
    ? `La recherche place ${ecart} collecte${ecart > 1 ? 's' : ''} de plus que la méthode simple.`
    : (gainTrajet > 0 ? `Même nombre de collectes, mais ${gainTrajet} min de trajet en moins.` : 'Les deux méthodes font aussi bien ce jour-là : le planning est facile.');
  const carte = (titre, p, gagnante) => `<div class="f08-carte ${gagnante ? 'gagnante' : ''}"><h3>${echapper(titre)}</h3><dl>
      <dt>Collectes placées</dt><dd>${p.nombrePlanifiees} / ${p.nombrePlanifiees + p.nonPlanifiees.length}</dd>
      <dt>Trajet total</dt><dd>${p.trajetTotalMin} min</dd>
      <dt>Temps de calcul</dt><dd>${p.dureeCalculMs} ms</dd>
      <dt>Pistes examinées</dt><dd>${p.noeudsExplores.toLocaleString('fr-FR')}</dd>
    </dl></div>`;
  return `<h2>Comparaison du ${echapper(dateLongue(recherche.jour))}</h2>
    <p class="f08-note">${echapper(conclusion)} La méthode simple prend les collectes dans l’ordre d’ouverture des créneaux, `
    + `à la première équipe libre : elle ne revient jamais sur un choix.</p>
    <div class="f08-comparaison">${carte('Méthode simple (glouton)', glouton, false)}${carte('Recherche', recherche, ecart > 0 || gainTrajet > 0)}</div>
    <h3>Planning de la méthode simple</h3>${frise(glouton, etat)}`;
}

function historique(etat) {
  if (!etat.plannings.length) return '';
  const lignes = [...etat.plannings].reverse();
  return `<h3>Historique</h3><div class="f08-historique">${tableau([
    { titre: 'N°', html: (p) => `<a data-planning="${echapper(p.id)}">${echapper(p.id)}</a>` },
    { titre: 'Jour', valeur: (p) => dateLongue(p.jour) },
    { titre: 'Méthode', valeur: (p) => (p.methode === 'RECHERCHE' ? 'recherche' : 'méthode simple') },
    { titre: 'Placées', valeur: (p) => `${p.nombrePlanifiees} / ${p.nombrePlanifiees + p.nonPlanifiees.length}` },
    { titre: 'Trajet', valeur: (p) => `${p.trajetTotalMin} min` },
    { titre: 'Statut', html: (p) => pastille(p.statut) },
  ], lignes)}</div>`;
}

function brancher(etat) {
  const { conteneur } = etat;
  const choix = conteneur.querySelector('[data-champ="jour"]');
  choix?.addEventListener('change', () => { etat.jour = choix.value; etat.comparaison = null; });

  conteneur.querySelector('[data-action="planifier"]')?.addEventListener('click', async () => {
    const nouveau = await tenter(() => api.planifier(etat.jour));
    if (!nouveau) return;
    etat.planning = nouveau;
    etat.comparaison = null;
    etat.plannings = (await tenter(() => api.planifications())) ?? etat.plannings;
    rendre(etat);
  });
  conteneur.querySelector('[data-action="comparer"]')?.addEventListener('click', async () => {
    const comparaison = await tenter(() => api.comparerPlanifications(etat.jour));
    if (!comparaison) return;
    etat.comparaison = comparaison;
    rendre(etat);
  });
  conteneur.querySelectorAll('[data-statut]').forEach((bouton) => bouton.addEventListener('click', async () => {
    const modifie = await tenter(() => api.changerStatutPlanification(etat.planning.id, bouton.dataset.statut));
    if (!modifie) return;
    const [collectes, plannings] = (await tenter(() => Promise.all([api.collectes(), api.planifications()]))) ?? [];
    if (collectes) {
      etat.collectes = indexer(collectes);
      etat.jours = joursAPlanifier(collectes);
    }
    etat.plannings = plannings ?? etat.plannings;
    etat.planning = modifie;
    rendre(etat);
  }));
  conteneur.querySelectorAll('[data-planning]').forEach((lien) => lien.addEventListener('click', async () => {
    const choisi = await tenter(() => api.planification(Number(lien.dataset.planning)));
    if (!choisi) return;
    etat.planning = choisi;
    etat.jour = choisi.jour;
    etat.comparaison = null;
    rendre(etat);
  }));
}
