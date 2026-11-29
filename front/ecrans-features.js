// Écran « Fonctionnalités » : liste des 15 features et ouverture de leurs écrans branchés dans features/registre.js.
import { echapper, entete, signalerErreur } from './commun.js';
import { FEATURES } from './features/registre.js';

export async function ecranFeatures(conteneur) {
  const cartes = FEATURES.map((f) => `
    <article class="feature-card">
      <span class="feature-id">${echapper(f.id)}</span>
      <h3>${echapper(f.nom)}</h3>
      <p>${echapper(f.algorithme)}${f.responsable ? ` · ${echapper(f.responsable)}` : ''}</p>
      <div class="feature-meta">
        ${f.ecran
          ? `<span class="status-pill">branchée</span><a class="run-btn" href="#feature-${f.id.toLowerCase()}">Ouvrir ↗</a>`
          : '<span class="status-pill statut-a_faire">à intégrer</span>'}
      </div>
    </article>`).join('');
  conteneur.innerHTML = entete('Les 15 fonctionnalités',
    'Chaque feature est développée dans son propre module, puis branchée ici via front/features/registre.js.') +
    `<div class="features-grid">${cartes}</div>`;
}

export async function ouvrirFeature(id, conteneur) {
  const feature = FEATURES.find((f) => f.id === id);
  if (!feature?.ecran) {
    conteneur.innerHTML = entete(id, "Cette feature n'est pas encore branchée.");
    return;
  }
  try {
    const module = await feature.ecran();
    await module.afficher(conteneur);
  } catch (erreur) {
    signalerErreur(`Écran ${id} : ${erreur.message}`);
  }
}
