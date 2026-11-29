// Utilitaires partagés par les écrans du front.

export const $ = (selecteur) => document.querySelector(selecteur);

// les textes viennent des utilisateurs : on les échappe avant de les insérer dans du HTML (anti-XSS)
export const echapper = (texte) => String(texte ?? '').replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);

export function signalerErreur(message = '') {
  const zone = $('#erreur');
  zone.textContent = message;
  zone.hidden = !message;
}

/** Exécute une action asynchrone en affichant son éventuelle erreur. */
export async function tenter(action) {
  signalerErreur();
  try {
    return await action();
  } catch (erreur) {
    signalerErreur(erreur.message);
    return undefined;
  }
}

/** Tableau HTML : colonnes = [{ titre, valeur: (ligne) => texte }]. Toutes les valeurs sont échappées. */
export function tableau(colonnes, lignes, vide = 'Aucune donnée.') {
  if (!lignes.length) return `<div class="empty-card">${echapper(vide)}</div>`;
  const entete = colonnes.map((c) => `<th>${echapper(c.titre)}</th>`).join('');
  const corps = lignes
    .map((l) => `<tr>${colonnes.map((c) => `<td>${c.html ? c.html(l) : echapper(c.valeur(l))}</td>`).join('')}</tr>`)
    .join('');
  return `<table class="data-table"><thead><tr>${entete}</tr></thead><tbody>${corps}</tbody></table>`;
}

/** Pastille de statut (A_PLANIFIER → « à planifier »). */
export const pastille = (statut) =>
  `<span class="status-pill statut-${echapper(statut).toLowerCase()}">${echapper(statut).toLowerCase().replaceAll('_', ' ')}</span>`;

/** Index id → objet, pour afficher une référence lisible à la place d'un identifiant. */
export const indexer = (liste) => new Map(liste.map((o) => [o.id, o]));

export const entete = (titre, description) =>
  `<h1 class="page-title">${echapper(titre)}</h1><p class="page-desc">${echapper(description)}</p>`;
