import { lire, envoyer } from '../api.js';

export async function afficher(conteneur) {
    conteneur.innerHTML = `
        <h2>F10 — Remise en état</h2>
        <p>Optimiser les réparations selon le budget disponible.</p>

        <label>Budget disponible (€)</label>
        <input id="f10-budget" type="number" min="0" step="1" value="100">

        <h3>Lots à réparer</h3>
        <div id="f10-lots">Chargement...</div>

        <button id="f10-generer">Générer la sélection</button>

        <h3>Résultats</h3>
        <div id="f10-resultat"></div>
    `;

    const zoneLots = conteneur.querySelector('#f10-lots');
    const resultat = conteneur.querySelector('#f10-resultat');
    const bouton = conteneur.querySelector('#f10-generer');

    try {
        const lots = await lire('/lots');
        const candidats = lots.filter(lot => lot.etat === 'A_REPARER');

        zoneLots.replaceChildren();

        if (!candidats.length) {
            zoneLots.textContent = 'Aucun lot à réparer.';
            bouton.disabled = true;
            return;
        }

        for (const lot of candidats) {
            const ligne = document.createElement('div');

            const choix = document.createElement('input');
            choix.type = 'checkbox';
            choix.dataset.lotId = lot.id;
            choix.checked = true;

            const label = document.createElement('span');
            label.textContent =
                ` ${lot.titre} — Valeur : ${lot.valeurEstimeeEuros} € `;

            const cout = document.createElement('input');
            cout.type = 'number';
            cout.min = '0';
            cout.step = '1';
            cout.placeholder = 'Coût de réparation (€)';
            cout.required = true;
            cout.dataset.coutLot = lot.id;

            ligne.append(choix, label, cout);
            zoneLots.append(ligne);
        }

        bouton.addEventListener('click', async () => {
            bouton.disabled = true;
            resultat.textContent = 'Calcul en cours...';

            try {
                const budget = conteneur.querySelector('#f10-budget');

                if (!budget.value || !budget.checkValidity()) {
                    throw new Error('Budget invalide.');
                }

                const couts = [...zoneLots.querySelectorAll(
                    'input[type="checkbox"]:checked'
                )].map(choix => {
                    const champ = zoneLots.querySelector(
                        `[data-cout-lot="${choix.dataset.lotId}"]`
                    );

                    if (!champ.value || !champ.checkValidity()) {
                        throw new Error('Renseigne tous les coûts sélectionnés.');
                    }

                    return {
                        lotId: Number(choix.dataset.lotId),
                        coutEuros: Number(champ.value)
                    };
                });

                const selection = await envoyer(
                    'POST',
                    '/remises-en-etat',
                    {
                        budgetEuros: Number(budget.value),
                        couts
                    }
                );

                resultat.innerHTML = `
                    <p>Budget : ${Number(selection.budgetEuros)} €</p>
                    <p>Coût total : ${Number(selection.coutTotal)} €</p>
                    <p>Valeur récupérée : ${Number(selection.valeurTotale)} €</p>
                    <p>Budget restant : ${Number(selection.budgetRestant)} €</p>
                    <p>Nombre de lots retenus : ${Number(selection.nombreLots)}</p>
                    <h4>Lots sélectionnés</h4>
                `;

                for (const ligne of selection.lignes) {
                    const lot = candidats.find(l => l.id === ligne.lotId);
                    const p = document.createElement('p');

                    p.textContent =
                        `${lot?.titre ?? ligne.lotId} — Coût : ${ligne.coutEuros} € — Valeur : ${ligne.valeurEuros} €`;

                    resultat.append(p);
                }

            } catch (e) {
                resultat.textContent = 'Erreur : ' + e.message;
            } finally {
                bouton.disabled = false;
            }
        });

    } catch (e) {
        zoneLots.textContent = 'Erreur : ' + e.message;
        bouton.disabled = true;
    }
}
