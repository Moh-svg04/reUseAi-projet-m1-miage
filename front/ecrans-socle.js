// Écrans du socle commun : consultation des données partagées par toutes les features.
import * as api from './api.js';
import { echapper, entete, indexer, pastille, tableau, tenter } from './commun.js';
import { FEATURES } from './features/registre.js';

const adresse = (a) => `${a.rue}, ${a.codePostal} ${a.ville}`;
const heure = (h) => (h ?? '').slice(0, 5);

async function accueil(conteneur) {
  const donnees = await tenter(() => Promise.all([api.collectes(), api.lots(), api.associations(), api.vehicules(), api.besoins('OUVERT')]));
  const [collectes, lots, associations, vehicules, besoins] = donnees ?? [[], [], [], [], []];
  const branchees = FEATURES.filter((f) => f.ecran).length;
  const carte = (icone, couleur, libelle, valeur, detail) => `<article class="stat-card"><div class="stat-top">
      <span class="stat-icon ${couleur}">${icone}</span></div><p>${libelle}</p><strong>${valeur}</strong><small>${detail}</small></article>`;
  conteneur.innerHTML = `
    <section class="welcome"><div><p class="eyebrow">BIENVENUE SUR REVIVE</p><h1>Donner une seconde vie<br>aux objets.</h1>
      <p class="sub">Organiser les collectes et redistribuer les objets aux associations qui en ont besoin.</p>
      <a class="btn-primary" href="#features">Voir les 15 fonctionnalités ↗</a></div>
      <div class="hero-art"><div class="art-circle"></div><div class="art-circle two"></div><div class="art-leaf">♻</div></div></section>
    <div class="section-heading"><div><p class="eyebrow">DONNÉES DU SOCLE</p><h2>Vue d'ensemble</h2></div></div>
    <div class="stats">
      ${carte('⌖', 'green', 'Collectes', collectes.length, `${collectes.filter((c) => c.statut === 'A_PLANIFIER').length} à planifier`)}
      ${carte('▦', 'orange', "Lots d'objets", lots.length, `${lots.filter((l) => l.statut === 'EN_STOCK').length} en stock`)}
      ${carte('♡', 'purple', 'Associations', associations.length, `${besoins.length} besoins ouverts`)}
      ${carte('▰', 'blue', 'Véhicules', vehicules.length, `${vehicules.filter((v) => v.disponible).length} disponibles`)}
    </div>
    <div class="section-heading"><div><p class="eyebrow">ALGORITHMES</p><h2>Avancement des features</h2></div>
      <span class="tag">${branchees} / 15 branchées</span></div>
    <div class="puces-features">${FEATURES.map((f) => `<a class="puce-feature ${f.ecran ? 'branchee' : ''}" href="#${f.ecran ? `feature-${f.id.toLowerCase()}` : 'features'}"
      title="${echapper(f.nom)}">${echapper(f.id)}</a>`).join('')}</div>`;
}

async function collectes(conteneur) {
  const [liste, zones] = (await tenter(() => Promise.all([api.collectes(), api.zones()]))) ?? [[], []];
  const parZone = indexer(zones);
  conteneur.innerHTML = entete('Collectes', 'Points de collecte : adresse, jour, créneau du donateur, coût estimé.') +
    tableau([
      { titre: 'Référence', valeur: (c) => c.reference },
      { titre: 'Adresse', valeur: (c) => adresse(c.adresse) },
      { titre: 'Zone', valeur: (c) => parZone.get(c.adresse.zoneId)?.code ?? '' },
      { titre: 'Date', valeur: (c) => c.dateCollecte },
      { titre: 'Créneau', valeur: (c) => `${heure(c.creneauDebut)}–${heure(c.creneauFin)}` },
      { titre: 'Coût (€)', valeur: (c) => c.coutEstimeEuros },
      { titre: 'Statut', html: (c) => pastille(c.statut) },
    ], liste, 'Aucune collecte. Lancez le back avec le profil demo pour charger le jeu de démonstration.');
}

async function lots(conteneur, statut = '') {
  const [liste, categories, collectesListe] = (await tenter(() => Promise.all([api.lots(statut), api.categories(), api.collectes()]))) ?? [[], [], []];
  const parCategorie = indexer(categories);
  const parCollecte = indexer(collectesListe);
  const options = ['', 'A_COLLECTER', 'EN_STOCK', 'AFFECTE', 'REDISTRIBUE', 'ECARTE']
    .map((s) => `<option value="${s}" ${s === statut ? 'selected' : ''}>${s ? s.toLowerCase().replaceAll('_', ' ') : 'tous les statuts'}</option>`).join('');
  conteneur.innerHTML = entete("Lots d'objets", "Entité pivot : chaque lot regroupe des objets de même catégorie et de même état.") +
    `<div class="filtres"><label>Statut <select id="filtre-statut">${options}</select></label></div>` +
    tableau([
      { titre: 'Référence', valeur: (l) => l.reference },
      { titre: 'Titre', valeur: (l) => l.titre },
      { titre: 'Catégorie', valeur: (l) => parCategorie.get(l.categorieId)?.libelle ?? '' },
      { titre: 'Collecte', valeur: (l) => parCollecte.get(l.collecteId)?.reference ?? '' },
      { titre: 'État', valeur: (l) => l.etat.toLowerCase().replaceAll('_', ' ') },
      { titre: 'Qté', valeur: (l) => l.quantite },
      { titre: 'Poids (kg)', valeur: (l) => l.poidsKg },
      { titre: 'Volume (m³)', valeur: (l) => l.volumeM3 },
      { titre: 'Valeur (€)', valeur: (l) => l.valeurEstimeeEuros },
      { titre: 'Statut', html: (l) => pastille(l.statut) },
    ], liste);
  conteneur.querySelector('#filtre-statut').addEventListener('change', (e) => lots(conteneur, e.target.value));
}

async function associations(conteneur) {
  const [liste, besoins, categories] = (await tenter(() => Promise.all([api.associations(), api.besoins(), api.categories()]))) ?? [[], [], []];
  const parAssociation = indexer(liste);
  const parCategorie = indexer(categories);
  conteneur.innerHTML = entete('Associations', 'Bénéficiaires des objets et besoins qu’elles expriment (priorité 1 = la plus urgente).') +
    tableau([
      { titre: 'Référence', valeur: (a) => a.reference },
      { titre: 'Nom', valeur: (a) => a.nom },
      { titre: 'Adresse', valeur: (a) => adresse(a.adresse) },
      { titre: 'Besoins ouverts', valeur: (a) => besoins.filter((b) => b.associationId === a.id && b.statut === 'OUVERT').length },
    ], liste) +
    `<div class="section-heading"><div><h2>Besoins</h2></div></div>` +
    tableau([
      { titre: 'Association', valeur: (b) => parAssociation.get(b.associationId)?.nom ?? '' },
      { titre: 'Catégorie', valeur: (b) => parCategorie.get(b.categorieId)?.libelle ?? '' },
      { titre: 'Quantité', valeur: (b) => b.quantite },
      { titre: 'Priorité', valeur: (b) => b.priorite },
      { titre: 'Date limite', valeur: (b) => b.dateLimite ?? '—' },
      { titre: 'Statut', html: (b) => pastille(b.statut) },
    ], besoins);
}

async function flotte(conteneur) {
  const [vehicules, equipes, depots] = (await tenter(() => Promise.all([api.vehicules(), api.equipes(), api.depots()]))) ?? [[], [], []];
  const parDepot = indexer(depots);
  conteneur.innerHTML = entete('Véhicules et équipes', 'Moyens logistiques rattachés aux dépôts.') +
    tableau([
      { titre: 'Véhicule', valeur: (v) => v.nom },
      { titre: 'Immatriculation', valeur: (v) => v.immatriculation },
      { titre: 'Poids max (kg)', valeur: (v) => v.capacitePoidsKg },
      { titre: 'Volume max (m³)', valeur: (v) => v.capaciteVolumeM3 },
      { titre: 'CO₂ (g/km)', valeur: (v) => v.emissionCo2GKm },
      { titre: 'Dépôt', valeur: (v) => parDepot.get(v.depotId)?.nom ?? '' },
      { titre: 'Disponible', valeur: (v) => (v.disponible ? 'oui' : 'non') },
    ], vehicules) +
    `<div class="section-heading"><div><h2>Équipes</h2></div></div>` +
    tableau([
      { titre: 'Équipe', valeur: (e) => e.nom },
      { titre: 'Effectif', valeur: (e) => e.effectif },
      { titre: 'Dépôt', valeur: (e) => parDepot.get(e.depotId)?.nom ?? '' },
      { titre: 'Disponible', valeur: (e) => (e.disponible ? 'oui' : 'non') },
    ], equipes) +
    `<div class="section-heading"><div><h2>Dépôts</h2></div></div>` +
    tableau([
      { titre: 'Dépôt', valeur: (d) => d.nom },
      { titre: 'Adresse', valeur: (d) => adresse(d.adresse) },
    ], depots);
}

async function tournees(conteneur) {
  const [liste, collectesListe, depots, vehicules] = (await tenter(() => Promise.all([api.tournees(), api.collectes(), api.depots(), api.vehicules()]))) ?? [[], [], [], []];
  const parCollecte = indexer(collectesListe);
  const parDepot = indexer(depots);
  const parVehicule = indexer(vehicules);
  conteneur.innerHTML = entete('Tournées', 'Ordre de passage des collectes (départ et retour au dépôt implicites). Produites par F06, F08, F11 ou saisies à la main.') +
    tableau([
      { titre: 'Référence', valeur: (t) => t.reference },
      { titre: 'Date', valeur: (t) => t.dateTournee },
      { titre: 'Dépôt', valeur: (t) => parDepot.get(t.depotId)?.nom ?? '' },
      { titre: 'Véhicule', valeur: (t) => parVehicule.get(t.vehiculeId)?.nom ?? '—' },
      { titre: 'Étapes', valeur: (t) => t.collectesOrdonnees.map((id) => parCollecte.get(id)?.reference ?? id).join(' → ') || '—' },
      { titre: 'Origine', valeur: (t) => t.origine },
      { titre: 'Statut', html: (t) => pastille(t.statut) },
    ], liste);
}

  async function carte(conteneur) {
  const [collectesListe, depots] = (await tenter(() => Promise.all([api.collectes(), api.depots()]))) ?? [[], []];
  conteneur.innerHTML = entete('Carte', 'Localisation des points de collecte et des dépôts.') +
    '<div id="map" style="height: 540px; width: 100%; border-radius: 8px; z-index: 1;"></div>';

  const map = L.map('map').setView([48.8566, 2.3522], 11);
  L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '&copy; OpenStreetMap',
  }).addTo(map);

  const limites = [];

  collectesListe.forEach((c) => {
    const lat = c.adresse?.latitude ?? c.latitude;
    const lon = c.adresse?.longitude ?? c.longitude;
    if (lat == null || lon == null) return;
    limites.push([lat, lon]);
    L.circleMarker([lat, lon], { radius: 7, color: '#2d6a4f', fillColor: '#52b788', fillOpacity: 0.9 })
      .bindPopup(`<strong>${echapper(c.reference)}</strong><br>${echapper(adresse(c.adresse))}`)
      .addTo(map);
  });

  depots.forEach((d) => {
    const lat = d.adresse?.latitude ?? d.latitude;
    const lon = d.adresse?.longitude ?? d.longitude;
    if (lat == null || lon == null) return;
    limites.push([lat, lon]);
    L.circleMarker([lat, lon], { radius: 8, color: '#1d3557', fillColor: '#457b9d', fillOpacity: 0.9 })
      .bindPopup(`<strong>Dépôt : ${echapper(d.nom)}</strong><br>${echapper(adresse(d.adresse))}`)
      .addTo(map);
  });

  if (limites.length > 0) {
    map.fitBounds(limites, { padding: [30, 30] });
  }
}

export const ECRANS_SOCLE = { accueil, collectes, lots, associations, flotte, tournees, carte };
