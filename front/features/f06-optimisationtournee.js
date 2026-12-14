// F06 — Optimisation d'une tournée multi-étapes (plus proche voisin + 2-opt).
// L'écran ne connaît que l'API REST : /optimisations-tournee pour F06, et l'API du socle pour les tournées,
// les collectes, les dépôts et les lots.
import * as api from '../api.js';
import { echapper, entete, indexer, pastille, tableau, tenter } from '../commun.js';

const OPTIMISABLES = ['BROUILLON', 'VALIDEE'];
/** Une couleur par optimisation sur la carte (choix de Camilia : avant en pointillés, après en trait plein). */
const COULEURS = ['#2d6a4f', '#e76f51', '#457b9d', '#9b5de5', '#f4a261', '#118ab2', '#c1121f', '#6a994e'];
const couleurDe = (rang) => COULEURS[rang % COULEURS.length];

let carte = null; // carte des optimisations (instance Leaflet, recréée à chaque affichage)
let carteTournee = null; // carte d'une tournée seule

export async function afficher(conteneur) {
  await rendre(conteneur, null);
}

/**
 * vue = null, { type: 'info', message }, { type: 'tournee', id } ou { type: 'optimisation', id }.
 */
async function rendre(conteneur, vue) {
  const [tournees, collectes, depots, optimisations] = (await tenter(() => Promise.all([
    api.tournees(), api.collectes(), api.depots(), api.optimisationsTournee(),
  ]))) ?? [[], [], [], []];
  const index = { tournees: indexer(tournees), collectes: indexer(collectes), depots: indexer(depots) };

  let detail = '';
  let dessinerTournee = null;
  let selection = 'tous';
  if (vue?.type === 'optimisation') {
    const optimisation = optimisations.find((o) => o.id === vue.id);
    if (optimisation) {
      detail = await detailOptimisation(optimisation, index);
      selection = String(optimisation.id);
    }
  } else if (vue?.type === 'tournee') {
    const tournee = index.tournees.get(vue.id);
    if (tournee) ({ html: detail, dessiner: dessinerTournee } = await detailTournee(tournee, index));
  } else if (vue?.type === 'info') {
    detail = `<div class="empty-card">${echapper(vue.message)}</div>`;
  }

  conteneur.innerHTML =
    entete("F06 — Optimisation d'une tournée",
      "Remet les collectes d'une tournée dans le meilleur ordre : on améliore par 2-opt l'ordre saisi et le plus "
      + 'proche voisin, puis on garde le plus court. La tournée optimisée remplace l\'ancienne, qui passe « annulée ». '
      + 'Limites surveillées : 5 h de conduite et 250 km par jour.')
    + '<div class="filtres"><button class="run-btn" data-action="exemples">Créer 3 tournées d\'exemple</button></div>'
    + detail
    + sectionCarte(optimisations, index, selection)
    + listeTournees(tournees, index)
    + historique(optimisations, index);

  conteneur.querySelector('[data-action="exemples"]').addEventListener('click', async () => {
    const creees = await tenter(() => api.creerTourneesExemple());
    if (creees) {
      await rendre(conteneur, { type: 'info', message: `${creees.length} tournée(s) d'exemple créée(s) : `
        + `${creees.map((t) => t.reference).join(', ')}. Cliquez sur « Optimiser » pour chacune, puis regardez la carte.` });
    }
  });
  conteneur.querySelectorAll('[data-optimiser]').forEach((bouton) => bouton.addEventListener('click', async () => {
    bouton.disabled = true;
    bouton.textContent = 'Calcul en cours…';
    const optimisation = await tenter(() => api.optimiserTournee(Number(bouton.dataset.optimiser)));
    await rendre(conteneur, optimisation ? { type: 'optimisation', id: optimisation.id } : vue);
  }));
  conteneur.querySelectorAll('[data-voir-tournee]').forEach((lien) => lien.addEventListener('click', () =>
    rendre(conteneur, { type: 'tournee', id: Number(lien.dataset.voirTournee) })));
  conteneur.querySelectorAll('[data-voir-optimisation]').forEach((lien) => lien.addEventListener('click', () =>
    rendre(conteneur, { type: 'optimisation', id: Number(lien.dataset.voirOptimisation) })));

  if (dessinerTournee) dessinerTournee();
  dessinerCarteOptimisations(optimisations, index, selection);
}

// ---------- une tournée (par exemple une tournée d'exemple pas encore optimisée) ----------

async function detailTournee(tournee, index) {
  const etapes = await etapesAvecLots(tournee, index);
  const html = `<div class="section-heading"><div><h2>Tournée ${echapper(tournee.reference)} ${pastille(tournee.statut)}</h2></div></div>`
    + `<p class="page-desc">${tournee.collectesOrdonnees.length} adresse(s), départ et retour au dépôt `
    + `${echapper(index.depots.get(tournee.depotId)?.nom ?? '')}. `
    + (OPTIMISABLES.includes(tournee.statut)
      ? `<button class="btn-primary" data-optimiser="${echapper(tournee.id)}">Optimiser cette tournée</button>`
      : '') + '</p>'
    + tableauEtapes(etapes)
    + '<div id="carte-f06-tournee" style="height: 360px; width: 100%; border-radius: 8px; z-index: 1;"></div>';
  return { html, dessiner: () => dessinerCarteTournee(index, tournee) };
}

// ---------- le résultat d'une optimisation ----------

async function detailOptimisation(o, index) {
  const avant = index.tournees.get(o.tourneeOrigineId);
  const apres = index.tournees.get(o.tourneeOptimiseeId);
  const etapes = apres ? await etapesAvecLots(apres, index) : [];
  const gainPourcent = o.kmOrdreSaisi > 0 ? Math.round((100 * o.kmGagnes) / o.kmOrdreSaisi) : 0;
  const carteChiffre = (libelle, valeur, precision) =>
    `<article class="stat-card"><p>${echapper(libelle)}</p><strong>${echapper(valeur)}</strong><small>${echapper(precision)}</small></article>`;

  const alertes = [];
  if (o.alerteDuree) alertes.push(`⚠️ Conduite estimée à ${duree(o.dureeConduiteMin)} : plus que la limite de ${duree(o.limiteConduiteMin)}.`);
  if (o.alerteDistance) alertes.push(`⚠️ ${km(o.kmApres)} : plus que la limite de ${km(o.limiteKm)} par jour.`);
  if (o.mesure !== 'ROUTE') {
    alertes.push(o.mesure === 'VOL_OISEAU'
      ? 'ℹ️ Carte routière non chargée : toutes les distances sont estimées à vol d\'oiseau (plus courtes que la route).'
      : `ℹ️ ${o.trajetsVolOiseau} trajet(s) sur ${o.trajetsTotal} estimé(s) à vol d'oiseau : la route ne les a pas trouvés.`);
  }

  return `<div class="section-heading"><div><h2>Optimisation n° ${echapper(o.id)} : `
    + `${echapper(avant?.reference ?? '?')} → ${echapper(apres?.reference ?? '?')}</h2></div></div>`
    + `<p class="page-desc">Calculée le ${echapper(new Date(o.dateCalcul).toLocaleString('fr-FR'))}. `
    + `L'ancienne tournée est ${avant ? pastille(avant.statut) : ''}, la nouvelle ${apres ? pastille(apres.statut) : ''}.</p>`
    + '<div class="stats">'
    + carteChiffre('Avant (ordre saisi)', km(o.kmOrdreSaisi), 'départ et retour au dépôt')
    + carteChiffre('Après optimisation', km(o.kmApres), `${km(o.kmGagnes)} gagnés (−${gainPourcent} %)`)
    + carteChiffre('Conduite estimée', duree(o.dureeConduiteMin), `limite ${duree(o.limiteConduiteMin)} · sur place ${duree(o.dureeServiceMin)}`)
    + carteChiffre('Mesure', libelleMesure(o.mesure), `${o.trajetsVolOiseau} trajet(s) à vol d'oiseau sur ${o.trajetsTotal}`)
    + '</div>'
    + (alertes.length ? `<div class="empty-card">${alertes.map(echapper).join('<br>')}</div>` : '')
    + tableau([
      { titre: 'Méthode', valeur: (l) => l.methode },
      { titre: 'Kilomètres', valeur: (l) => km(l.km) },
      { titre: '', valeur: (l) => (l.gagnante ? '✅ retenue' : '') },
    ], [
      { methode: 'Ordre saisi (sans amélioration)', km: o.kmOrdreSaisi, gagnante: false },
      { methode: 'Ordre saisi + 2-opt', km: o.kmSaisiDeuxOpt, gagnante: o.methodeGagnante === 'ORDRE_SAISI' },
      { methode: 'Plus proche voisin + 2-opt', km: o.kmVoisinDeuxOpt, gagnante: o.methodeGagnante === 'PLUS_PROCHE_VOISIN' },
    ])
    + '<div class="section-heading"><div><h2>Nouvel ordre de passage</h2></div></div>'
    + tableauEtapes(etapes);
}

/** Pour chaque adresse de la tournée : la collecte, ses lots et la distance depuis l'étape précédente. */
async function etapesAvecLots(tournee, index) {
  const lotsParCollecte = (await tenter(() => Promise.all(
    tournee.collectesOrdonnees.map((id) => api.lotsDeCollecte(id))))) ?? tournee.collectesOrdonnees.map(() => []);
  const depot = index.depots.get(tournee.depotId);
  let precedente = depot?.adresse;
  return tournee.collectesOrdonnees.map((id, rang) => {
    const collecte = index.collectes.get(id);
    const distance = precedente && collecte ? kmVolOiseau(precedente, collecte.adresse) : null;
    precedente = collecte?.adresse ?? precedente;
    return { rang: rang + 1, collecte, lots: lotsParCollecte[rang], distance };
  });
}

function tableauEtapes(etapes) {
  return tableau([
    { titre: 'N°', valeur: (e) => e.rang },
    { titre: 'Collecte', valeur: (e) => (e.collecte ? `${e.collecte.reference} — ${adresse(e.collecte.adresse)}` : '') },
    { titre: 'Lots', valeur: (e) => e.lots.map((l) => `${l.titre} (×${l.quantite})`).join(', ') || 'aucun lot' },
    { titre: 'Durée sur place', valeur: (e) => (e.collecte ? duree(e.collecte.dureeServiceMin) : '') },
    { titre: 'Distance depuis l\'étape précédente', valeur: (e) => (e.distance == null ? '' : `${km(e.distance)} à vol d'oiseau`) },
  ], etapes, 'Aucune adresse.');
}

// ---------- listes ----------

function listeTournees(tournees, index) {
  const optimisables = tournees.filter((t) => OPTIMISABLES.includes(t.statut));
  return '<div class="section-heading"><div><h2>Tournées à optimiser</h2></div></div>' + tableau([
    { titre: 'Tournée', html: (t) => `<button class="run-btn" data-voir-tournee="${echapper(t.id)}">${echapper(t.reference)}</button>` },
    { titre: 'Date', valeur: (t) => new Date(t.dateTournee).toLocaleDateString('fr-FR') },
    { titre: 'Dépôt', valeur: (t) => index.depots.get(t.depotId)?.nom ?? '' },
    { titre: 'Adresses', valeur: (t) => t.collectesOrdonnees.length },
    { titre: 'Origine', valeur: (t) => t.origine },
    { titre: 'Statut', html: (t) => pastille(t.statut) },
    { titre: '', html: (t) => `<button class="btn-primary" data-optimiser="${echapper(t.id)}">Optimiser</button>` },
  ], optimisables, 'Aucune tournée « brouillon » ou « validée » : créez des tournées d\'exemple.');
}

function historique(optimisations, index) {
  if (!optimisations.length) return '';
  return '<div class="section-heading"><div><h2>Historique des optimisations</h2></div></div>' + tableau([
    { titre: 'N°', html: (o) => `<button class="run-btn" data-voir-optimisation="${echapper(o.id)}">n° ${echapper(o.id)}</button>` },
    { titre: 'Calculée le', valeur: (o) => new Date(o.dateCalcul).toLocaleString('fr-FR') },
    { titre: 'Tournées', valeur: (o) => `${index.tournees.get(o.tourneeOrigineId)?.reference ?? '?'} → ${index.tournees.get(o.tourneeOptimiseeId)?.reference ?? '?'}` },
    { titre: 'Avant → après', valeur: (o) => `${km(o.kmOrdreSaisi)} → ${km(o.kmApres)}` },
    { titre: 'Méthode retenue', valeur: (o) => (o.methodeGagnante === 'ORDRE_SAISI' ? 'ordre saisi + 2-opt' : 'plus proche voisin + 2-opt') },
    { titre: 'Mesure', valeur: (o) => libelleMesure(o.mesure) },
    { titre: 'Alertes', valeur: (o) => [o.alerteDuree ? 'durée' : '', o.alerteDistance ? 'distance' : ''].filter(Boolean).join(', ') || 'aucune' },
  ], [...optimisations].reverse());
}

// ---------- carte des optimisations : une couleur par optimisation, menu « Afficher » ----------

function sectionCarte(optimisations, index, selection) {
  if (!optimisations.length) return '';
  const nom = (o) => `n° ${o.id} — ${index.tournees.get(o.tourneeOrigineId)?.reference ?? '?'} → `
    + `${index.tournees.get(o.tourneeOptimiseeId)?.reference ?? '?'} (${km(o.kmOrdreSaisi)} → ${km(o.kmApres)})`;
  const options = ['<option value="tous">Tous les trajets</option>']
    .concat(optimisations.map((o) => `<option value="${echapper(o.id)}"${String(o.id) === selection ? ' selected' : ''}>`
      + `${echapper(nom(o))}</option>`));
  const legende = optimisations.map((o, rang) =>
    `<span class="tag" style="border-left: 6px solid ${couleurDe(rang)}; padding-left: 6px">n° ${echapper(o.id)}</span>`).join(' ');
  return '<div class="section-heading"><div><h2>Carte des trajets</h2></div></div>'
    + `<div class="filtres"><label>Afficher : <select id="choix-trajet">${options.join('')}</select></label></div>`
    + `<p class="page-desc">Une couleur par optimisation : <b>pointillés</b> = trajet avant, <b>trait plein</b> = trajet après. ${legende}</p>`
    + '<div id="carte-f06" style="height: 460px; width: 100%; border-radius: 8px; z-index: 1;"></div>';
}

function dessinerCarteOptimisations(optimisations, index, selection) {
  const zone = document.getElementById('carte-f06');
  if (!zone) return;
  if (typeof L === 'undefined') {
    zone.outerHTML = '<div class="empty-card">Carte indisponible (pas de connexion internet pour charger Leaflet).</div>';
    return;
  }
  if (carte) carte.remove();
  carte = nouvelleCarte(zone);
  const carteDessinee = carte;

  const groupes = new Map();
  optimisations.forEach((o, rang) => {
    const couleur = couleurDe(rang);
    const avant = index.tournees.get(o.tourneeOrigineId);
    const apres = index.tournees.get(o.tourneeOptimiseeId);
    const groupe = L.featureGroup();
    if (avant) {
      L.polyline(circuit(avant, index), { color: couleur, weight: 3, opacity: 0.75, dashArray: '6 8' })
        .bindTooltip(`n° ${o.id} — avant : ${echapper(avant.reference)} (${km(o.kmOrdreSaisi)})`).addTo(groupe);
    }
    if (apres) {
      L.polyline(circuit(apres, index), { color: couleur, weight: 4 })
        .bindTooltip(`n° ${o.id} — après : ${echapper(apres.reference)} (${km(o.kmApres)})`).addTo(groupe);
      marquerEtapes(apres, index, couleur, groupe);
      marquerDepot(apres, index, groupe);
    }
    groupes.set(String(o.id), groupe);
  });

  const afficherTrajets = (choix) => {
    const visibles = [];
    groupes.forEach((groupe, id) => {
      if (choix === 'tous' || choix === id) {
        groupe.addTo(carteDessinee);
        visibles.push(groupe);
      } else {
        groupe.remove();
      }
    });
    if (visibles.length) recadrer(carteDessinee, L.featureGroup(visibles).getBounds());
  };
  document.getElementById('choix-trajet')?.addEventListener('change', (e) => afficherTrajets(e.target.value));
  afficherTrajets(groupes.has(selection) ? selection : 'tous');
}

/** Une tournée seule (pas encore optimisée), dans sa propre carte. */
function dessinerCarteTournee(index, tournee) {
  const zone = document.getElementById('carte-f06-tournee');
  if (!zone || typeof L === 'undefined') return;
  if (carteTournee) carteTournee.remove();
  carteTournee = nouvelleCarte(zone);
  const groupe = L.featureGroup().addTo(carteTournee);
  L.polyline(circuit(tournee, index), { color: '#6b7a71', weight: 3, dashArray: '6 8' })
    .bindTooltip(`Tournée : ${echapper(tournee.reference)}`).addTo(groupe);
  marquerEtapes(tournee, index, '#6b7a71', groupe);
  marquerDepot(tournee, index, groupe);
  recadrer(carteTournee, groupe.getBounds());
}

function nouvelleCarte(zone) {
  const instance = L.map(zone).setView([48.8566, 2.3522], 12);
  L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', { maxZoom: 19, attribution: '&copy; OpenStreetMap' }).addTo(instance);
  return instance;
}

/** Recadrer après la mise en page : sinon Leaflet calcule le zoom sur une zone de taille encore inconnue. */
function recadrer(instance, cadre) {
  requestAnimationFrame(() => {
    instance.invalidateSize();
    if (cadre.isValid()) instance.fitBounds(cadre, { padding: [30, 30] });
  });
}

const position = (adr) => [adr.latitude, adr.longitude];

/** Départ du dépôt, passage par les collectes dans l'ordre, retour au dépôt (lignes droites entre les points). */
function circuit(tournee, index) {
  const depot = index.depots.get(tournee.depotId);
  const points = tournee.collectesOrdonnees.map((id) => index.collectes.get(id)?.adresse).filter(Boolean).map(position);
  return depot ? [position(depot.adresse), ...points, position(depot.adresse)] : points;
}

function marquerEtapes(tournee, index, couleur, groupe) {
  tournee.collectesOrdonnees.forEach((id, rang) => {
    const collecte = index.collectes.get(id);
    if (!collecte) return;
    L.marker(position(collecte.adresse), {
      icon: L.divIcon({ className: '', html: `<div style="background:${couleur};color:#fff;border-radius:50%;width:22px;height:22px;line-height:22px;text-align:center;font-size:11px;font-weight:700;border:1px solid #fff">${rang + 1}</div>` }),
    }).bindPopup(`<strong>${rang + 1}. ${echapper(collecte.reference)}</strong><br>${echapper(adresse(collecte.adresse))}<br>${echapper(tournee.reference)}`)
      .addTo(groupe);
  });
}

function marquerDepot(tournee, index, groupe) {
  const depot = index.depots.get(tournee.depotId);
  if (!depot) return;
  L.circleMarker(position(depot.adresse), { radius: 9, color: '#1d3557', fillColor: '#457b9d', fillOpacity: 0.95 })
    .bindPopup(`<strong>Dépôt : ${echapper(depot.nom)}</strong>`).addTo(groupe);
}

// ---------- petits outils ----------

const adresse = (a) => (a ? `${a.rue}, ${a.codePostal} ${a.ville}` : '');
const km = (valeur) => `${Number(valeur).toFixed(1).replace('.', ',')} km`;
const duree = (minutes) => `${Math.floor(minutes / 60)} h ${String(Math.round(minutes % 60)).padStart(2, '0')}`;
const libelleMesure = (mesure) => ({ ROUTE: 'par la route', VOL_OISEAU: 'à vol d\'oiseau', MIXTE: 'route + vol d\'oiseau' })[mesure] ?? mesure;

/** Distance à vol d'oiseau (haversine), pour situer chaque adresse par rapport à la précédente. */
function kmVolOiseau(a, b) {
  const rad = Math.PI / 180;
  const dLat = (b.latitude - a.latitude) * rad;
  const dLon = (b.longitude - a.longitude) * rad;
  const h = Math.sin(dLat / 2) ** 2 + Math.cos(a.latitude * rad) * Math.cos(b.latitude * rad) * Math.sin(dLon / 2) ** 2;
  return 2 * 6371 * Math.asin(Math.sqrt(h));
}
