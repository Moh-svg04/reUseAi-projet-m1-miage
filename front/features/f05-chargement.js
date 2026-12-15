import { genererChargement, lots, vehicules } from '../api.js';
import { entete } from '../commun.js';

const nombre = (valeur, maximumFractionDigits = 1) =>
    new Intl.NumberFormat('fr-FR', { maximumFractionDigits }).format(valeur);

function ajouterTexte(parent, balise, texte, classe = '') {
    const element = document.createElement(balise);
    if (classe) element.className = classe;
    element.textContent = texte;
    parent.append(element);
    return element;
}

function ajouterChoix(zone, id, titre, detail, checked = true) {
    const label = document.createElement('label');
    label.className = 'f05-choice';

    const input = document.createElement('input');
    input.type = 'checkbox';
    input.value = id;
    input.checked = checked;

    const contenu = document.createElement('span');
    contenu.className = 'f05-choice-copy';
    ajouterTexte(contenu, 'strong', titre);
    ajouterTexte(contenu, 'small', detail);

    label.append(input, contenu);
    zone.append(label);
}

function afficherPlan(resultat, plan, listeLots) {
    if (!Array.isArray(plan.lignes)
            || !Array.isArray(plan.lotsNonAffectes)
            || !Array.isArray(plan.remplissages)) {
        throw new Error('La réponse du serveur ne contient pas les détails du plan.');
    }

    resultat.replaceChildren();

    const resume = document.createElement('section');
    resume.className = 'f05-result-card';
    ajouterTexte(resume, 'h2', `Plan de chargement #${plan.id}`, 'f05-result-title');

    const statistiques = document.createElement('div');
    statistiques.className = 'stats f05-stats';
    [
        ['Véhicules utilisés', plan.nombreVehiculesUtilises, 'green'],
        ['Lots affectés', plan.lignes.length - plan.lotsNonAffectes.length, 'blue'],
        ['Lots non affectés', plan.lotsNonAffectes.length, 'orange'],
        ['Contraintes respectées', plan.contraintesRespectees, 'purple'],
    ].forEach(([libelle, valeur, couleur]) => {
        const carte = document.createElement('article');
        carte.className = 'stat-card';
        ajouterTexte(carte, 'p', libelle);
        ajouterTexte(carte, 'strong', String(valeur ?? 0));
        carte.classList.add(`f05-stat-${couleur}`);
        statistiques.append(carte);
    });

    resume.append(statistiques);
    resultat.append(resume);

    if (plan.remplissages.length) {
        const section = document.createElement('section');
        section.className = 'f05-result-card';
        ajouterTexte(section, 'h3', 'Répartition par véhicule', 'f05-section-title');

        for (const remplissage of plan.remplissages) {
            const vehicule = document.createElement('article');
            vehicule.className = 'f05-vehicle-result';
            ajouterTexte(vehicule, 'h4', remplissage.nom);

            [
                ['Poids', remplissage.poidsUtilise, remplissage.capacitePoids, 'kg', remplissage.tauxPoids],
                ['Volume', remplissage.volumeUtilise, remplissage.capaciteVolume, 'm³', remplissage.tauxVolume],
            ].forEach(([libelle, utilise, capacite, unite, taux]) => {
                const ligne = document.createElement('div');
                ligne.className = 'f05-capacity';
                const texte = document.createElement('div');
                texte.className = 'f05-capacity-label';
                ajouterTexte(texte, 'span', libelle);
                ajouterTexte(texte, 'strong',
                    `${nombre(utilise)} / ${nombre(capacite)} ${unite} · ${nombre(taux)} %`);

                const barre = document.createElement('progress');
                barre.max = 100;
                barre.value = Math.min(100, Math.max(0, Number(taux) || 0));
                barre.setAttribute('aria-label', `Remplissage en ${libelle.toLowerCase()}`);
                ligne.append(texte, barre);
                vehicule.append(ligne);
            });

            const lotsVehicule = plan.lignes.filter(
                (ligne) => ligne.vehiculeId === remplissage.vehiculeId
            );
            const liste = document.createElement('ul');
            liste.className = 'f05-assigned-lots';
            lotsVehicule.forEach((ligne) => {
                const lot = listeLots.find((element) => element.id === ligne.lotId);
                ajouterTexte(liste, 'li', lot?.titre ?? `Lot #${ligne.lotId}`);
            });
            vehicule.append(liste);
            section.append(vehicule);
        }

        resultat.append(section);
    }

    if (plan.lotsNonAffectes.length) {
        const section = document.createElement('section');
        section.className = 'f05-result-card f05-unassigned';
        ajouterTexte(section, 'h3', 'Lots non affectés', 'f05-section-title');
        ajouterTexte(section, 'p',
            'Aucun véhicule sélectionné ne disposait des capacités nécessaires pour ces lots.');
        const liste = document.createElement('ul');
        plan.lotsNonAffectes.forEach((ligne) => {
            const lot = listeLots.find((element) => element.id === ligne.lotId);
            ajouterTexte(liste, 'li', lot?.titre ?? `Lot #${ligne.lotId}`);
        });
        section.append(liste);
        resultat.append(section);
    }
}

export async function afficher(conteneur) {
    conteneur.innerHTML = entete(
        'Répartition des objets dans les véhicules',
        'Composez un plan de chargement qui respecte les limites de poids et de volume de chaque véhicule.'
    ) + `
        <section class="f05-intro">
            <span class="feature-id">F05 · FIRST FIT DECREASING</span>
            <p>Les lots sont triés du plus lourd au plus léger, puis placés dans le premier véhicule compatible. Les lots qui ne peuvent pas être chargés restent visibles dans le bilan.</p>
        </section>
        <div class="f05-selectors">
            <section class="f05-panel">
                <div class="f05-panel-heading">
                    <div><p class="eyebrow">ÉTAPE 1</p><h2>Choisir les lots</h2></div>
                    <button class="run-btn" type="button" data-select="lots">Tout désélectionner</button>
                </div>
                <p class="f05-panel-hint">Sélectionnez les lots à inclure dans ce plan.</p>
                <div id="f05-lots" class="f05-choice-list"></div>
                <p id="f05-lots-empty" class="empty-card" hidden>Aucun lot n'est disponible.</p>
            </section>
            <section class="f05-panel">
                <div class="f05-panel-heading">
                    <div><p class="eyebrow">ÉTAPE 2</p><h2>Choisir les véhicules</h2></div>
                    <button class="run-btn" type="button" data-select="vehicules">Tout désélectionner</button>
                </div>
                <p class="f05-panel-hint">Seuls les véhicules actuellement disponibles sont proposés.</p>
                <div id="f05-vehicules" class="f05-choice-list"></div>
                <p id="f05-vehicules-empty" class="empty-card" hidden>Aucun véhicule disponible.</p>
            </section>
        </div>
        <div class="f05-actions">
            <p id="f05-selection" class="f05-panel-hint" aria-live="polite"></p>
            <button id="f05-generer" class="btn-primary" type="button" disabled>Générer le plan</button>
        </div>
        <p id="f05-message" class="f05-message" role="status" aria-live="polite"></p>
        <div id="f05-resultat" class="f05-results"></div>
    `;

    const zoneLots = conteneur.querySelector('#f05-lots');
    const zoneVehicules = conteneur.querySelector('#f05-vehicules');
    const resultat = conteneur.querySelector('#f05-resultat');
    const message = conteneur.querySelector('#f05-message');
    const bouton = conteneur.querySelector('#f05-generer');
    const selection = conteneur.querySelector('#f05-selection');
    const boutonLots = conteneur.querySelector('[data-select="lots"]');
    const boutonVehicules = conteneur.querySelector('[data-select="vehicules"]');

    const casesLots = () => [...zoneLots.querySelectorAll('input[type="checkbox"]')];
    const casesVehicules = () => [...zoneVehicules.querySelectorAll('input[type="checkbox"]')];

    function actualiserSelection() {
        const nombreLots = casesLots().filter((caseLot) => caseLot.checked).length;
        const nombreVehicules = casesVehicules().filter((caseVehicule) => caseVehicule.checked).length;
        selection.textContent = `${nombreLots} lot(s) et ${nombreVehicules} véhicule(s) sélectionné(s)`;
        bouton.disabled = nombreLots === 0 || nombreVehicules === 0;
        boutonLots.textContent = casesLots().length > 0
                && casesLots().every((caseLot) => caseLot.checked)
            ? 'Tout désélectionner'
            : 'Tout sélectionner';
        boutonVehicules.textContent = casesVehicules().length > 0
                && casesVehicules().every((caseVehicule) => caseVehicule.checked)
            ? 'Tout désélectionner'
            : 'Tout sélectionner';
    }

    try {
        const [listeLots, listeVehicules] = await Promise.all([lots(), vehicules(true)]);
        if (!Array.isArray(listeLots) || !Array.isArray(listeVehicules)) {
            throw new Error('L’API a renvoyé un format de données inattendu.');
        }

        listeLots.forEach((lot) => {
            ajouterChoix(
                zoneLots,
                lot.id,
                lot.titre,
                `${nombre(lot.poidsKg)} kg · ${nombre(lot.volumeM3)} m³`
            );
        });

        listeVehicules.forEach((vehicule) => {
            ajouterChoix(
                zoneVehicules,
                vehicule.id,
                vehicule.nom,
                `${nombre(vehicule.capacitePoidsKg)} kg · ${nombre(vehicule.capaciteVolumeM3)} m³`
            );
        });

        conteneur.querySelector('#f05-lots-empty').hidden = listeLots.length > 0;
        conteneur.querySelector('#f05-vehicules-empty').hidden = listeVehicules.length > 0;

        zoneLots.addEventListener('change', actualiserSelection);
        zoneVehicules.addEventListener('change', actualiserSelection);
        boutonLots.addEventListener('click', () => {
            const cases = casesLots();
            const toutCoche = cases.every((caseLot) => caseLot.checked);
            cases.forEach((caseLot) => { caseLot.checked = !toutCoche; });
            actualiserSelection();
        });
        boutonVehicules.addEventListener('click', () => {
            const cases = casesVehicules();
            const toutCoche = cases.every((caseVehicule) => caseVehicule.checked);
            cases.forEach((caseVehicule) => { caseVehicule.checked = !toutCoche; });
            actualiserSelection();
        });

        actualiserSelection();
        bouton.addEventListener('click', async () => {
            const lotIds = casesLots()
                .filter((caseLot) => caseLot.checked)
                .map((caseLot) => Number(caseLot.value));
            const vehiculeIds = casesVehicules()
                .filter((caseVehicule) => caseVehicule.checked)
                .map((caseVehicule) => Number(caseVehicule.value));

            bouton.disabled = true;
            message.className = 'f05-message';
            message.textContent = 'Génération du plan en cours…';
            resultat.replaceChildren();

            try {
                const plan = await genererChargement({ lotIds, vehiculeIds });
                afficherPlan(resultat, plan, listeLots);
                message.textContent = 'Le plan de chargement a été enregistré.';
                message.classList.add('f05-success');
            } catch (erreur) {
                message.textContent = `Impossible de générer le plan : ${erreur.message}`;
                message.classList.add('f05-error');
            } finally {
                actualiserSelection();
            }
        });
    } catch (erreur) {
        message.textContent = `Impossible de charger les lots et les véhicules : ${erreur.message}`;
        message.classList.add('f05-error');
    }
}
