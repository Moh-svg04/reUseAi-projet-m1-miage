import * as api from '../api.js';
import { echapper, entete, indexer, pastille, tableau, tenter } from '../commun.js';

const PALETTE = ['#e63946', '#2a9d8f', '#e9c46a', '#457b9d', '#f4a261', '#8338ec'];
const formaterAdresse = (a) => (a ? `${a.rue}, ${a.codePostal} ${a.ville}` : 'Adresse non renseignée');
const formaterHeure = (h) => (h ?? '').slice(0, 5);

export async function afficher(conteneur) {
  conteneur.innerHTML =
    entete('F03 — Regroupement géographique', 'Visualisation des collectes à planifier et regroupement par zones proches (DBSCAN).') +
    `
    <style>#map-f03 img { max-width: none !important; max-height: none !important; }</style>
    <div style="display: flex; align-items: center; gap: 12px; margin-bottom: 12px;">
      <button id="f03-toggle" class="run-btn" type="button">Activer le regroupement (DBSCAN)</button>
      <span id="f03-mode" style="font-size: 0.9rem; color: #555;">Vue actuelle : points bruts</span>
    </div>
    <div id="map-f03" style="height: 480px; width: 100%; border-radius: 8px; z-index: 1;"></div>
    <div id="f03-resultat" style="margin-top: 16px;"></div>
    `;

  const map = L.map('map-f03').setView([48.8566, 2.3522], 11);
  L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '&copy; OpenStreetMap',
  }).addTo(map);
  setTimeout(() => map.invalidateSize(), 100);

  const calquePoints = L.layerGroup().addTo(map);
  const bouton = conteneur.querySelector('#f03-toggle');
  const libelleMode = conteneur.querySelector('#f03-mode');
  const zoneResultat = conteneur.querySelector('#f03-resultat');

  // Chargement initial des collectes à planifier + indexation par identifiant
  const collectes = (await tenter(() => api.collectes('A_PLANIFIER'))) ?? [];
  const parId = indexer(collectes);

  let regroupementActif = false;
  let resultatDbscan = null;

  const afficherVueBrute = () => {
    afficherPointsBruts(map, calquePoints, collectes);
    zoneResultat.innerHTML = `<p><strong>${collectes.length}</strong> collecte(s) à planifier affichée(s).</p>`;
    bouton.textContent = 'Activer le regroupement (DBSCAN)';
    libelleMode.textContent = 'Vue actuelle : points bruts';
    regroupementActif = false;
  };

  // Affichage par défaut à l'ouverture de la page
  afficherVueBrute();

  // Gestion du clic sur l'interrupteur ON / OFF
  bouton.addEventListener('click', async () => {
    if (regroupementActif) {
      afficherVueBrute();
      return;
    }

    // Appel au back-end Java uniquement si le calcul n'a pas encore été fait
    if (!resultatDbscan) {
      resultatDbscan = await tenter(async () => {
        const reponse = await fetch('/api/v1/regroupements');
        if (!reponse.ok) throw new Error(`Endpoint F03 indisponible (${reponse.status})`);
        return reponse.json();
      });
    }

    if (!resultatDbscan) return;

    afficherClusters(map, calquePoints, resultatDbscan, parId);
    afficherDetailZones(zoneResultat, resultatDbscan, parId);
    bouton.textContent = 'Revenir aux points bruts';
    libelleMode.textContent = 'Vue actuelle : zones regroupées (DBSCAN)';
    regroupementActif = true;
  });
}

function afficherPointsBruts(map, calque, collectes) {
  calque.clearLayers();
  const limites = [];

  collectes.forEach((c) => {
    const lat = c.adresse?.latitude ?? c.latitude;
    const lon = c.adresse?.longitude ?? c.longitude;
    if (lat == null || lon == null) return;

    limites.push([lat, lon]);
    L.circleMarker([lat, lon], { radius: 7, color: '#2d6a4f', fillColor: '#52b788', fillOpacity: 0.9 })
      .bindPopup(`<strong>${echapper(c.reference)}</strong><br>${echapper(formaterAdresse(c.adresse))}`)
      .addTo(calque);
  });

  if (limites.length > 0) map.fitBounds(limites, { padding: [30, 30] });
}

function afficherClusters(map, calque, resultat, parId) {
  calque.clearLayers();
  const limites = [];

  resultat.groupes.forEach((groupe, idx) => {
    const couleur = PALETTE[idx % PALETTE.length];

    groupe.points.forEach((p) => {
      const collecte = parId.get(p.id) ?? p;
      const coords = [p.position.latitude, p.position.longitude];
      limites.push(coords);

      L.circleMarker(coords, { radius: 8, color: couleur, fillColor: couleur, fillOpacity: 0.9 })
        .bindPopup(`<strong>Zone #${echapper(String(groupe.numero))}</strong> · ${echapper(collecte.reference ?? String(p.id))}<br>${echapper(formaterAdresse(collecte.adresse))}`)
        .addTo(calque);
    });
  });

  resultat.pointsIsoles.forEach((p) => {
    const collecte = parId.get(p.id) ?? p;
    const coords = [p.position.latitude, p.position.longitude];
    limites.push(coords);

    L.circleMarker(coords, { radius: 6, color: '#6c757d', fillColor: '#adb5bd', fillOpacity: 0.75 })
      .bindPopup(`<strong>Point isolé (bruit)</strong> · ${echapper(collecte.reference ?? String(p.id))}<br>${echapper(formaterAdresse(collecte.adresse))}`)
      .addTo(calque);
  });

  if (limites.length > 0) map.fitBounds(limites, { padding: [30, 30] });
}

function comparerParDateEtHeure(a, b) {
  const dateA = a.dateCollecte || '9999-12-31';
  const dateB = b.dateCollecte || '9999-12-31';
  if (dateA !== dateB) return dateA.localeCompare(dateB);

  const heureA = (a.creneauDebut ?? a.creneau?.debut) || '99:99';
  const heureB = (b.creneauDebut ?? b.creneau?.debut) || '99:99';
  if (heureA !== heureB) return heureA.localeCompare(heureB);

  return (a.reference ?? '').localeCompare(b.reference ?? '');
}

function afficherDetailZones(zoneResultat, resultat, parId) {
  const colonnes = [
    { titre: 'Référence', valeur: (c) => c.reference ?? c.id },
    { titre: 'Adresse', valeur: (c) => formaterAdresse(c.adresse) },
    { titre: 'Date', valeur: (c) => c.dateCollecte ?? '—' },
    { titre: 'Créneau', valeur: (c) => (c.creneauDebut ? `${formaterHeure(c.creneauDebut)}–${formaterHeure(c.creneauFin)}` : '—') },
    { titre: 'Statut', html: (c) => (c.statut ? pastille(c.statut) : '') },
  ];

  const blocsGroupes = resultat.groupes.map((groupe, idx) => {
    const couleur = PALETTE[idx % PALETTE.length];
    const collectesDuGroupe = groupe.points
      .map((p) => parId.get(p.id) ?? p)
      .sort(comparerParDateEtHeure);

    return `
      <details style="margin-bottom: 10px; border: 1px solid #dce1d8; border-radius: 8px; padding: 10px 14px; background: #fff;">
        <summary style="cursor: pointer; font-weight: 600; display: flex; align-items: center; gap: 8px;">
          <span style="display: inline-block; width: 12px; height: 12px; border-radius: 50%; background: ${couleur};"></span>
          Zone #${echapper(String(groupe.numero))} — ${collectesDuGroupe.length} collecte(s)
        </summary>
        <div style="margin-top: 12px;">
          ${tableau(colonnes, collectesDuGroupe)}
        </div>
      </details>
    `;
  }).join('');

  const collectesIsolees = resultat.pointsIsoles
    .map((p) => parId.get(p.id) ?? p)
    .sort(comparerParDateEtHeure);

  const blocIsoles = collectesIsolees.length > 0 ? `
    <details style="margin-top: 14px; border: 1px solid #dce1d8; border-radius: 8px; padding: 10px 14px; background: #f8f9fa;">
      <summary style="cursor: pointer; font-weight: 600; color: #555;">
        Points isolés (hors zone) — ${collectesIsolees.length} collecte(s)
      </summary>
      <div style="margin-top: 12px;">
        ${tableau(colonnes, collectesIsolees)}
      </div>
    </details>
  ` : '';

  zoneResultat.innerHTML = blocsGroupes + blocIsoles;
}