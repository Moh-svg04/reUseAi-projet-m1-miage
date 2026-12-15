/**
 * F09 - Réapprovisionnement intelligent du stock (Politique à seuil)
 */

const API_BASE = '/api/f09';

let etatF09 = {
  parametres: {
    coefficientServiceZ: 1.65,
    stockMax: 50,
    joursHistoriqueMin: 7,
    seuilDefautSansHistorique: 5,
    quantiteDefautSansHistorique: 10
  },
  categories: [],
  decisions: [],
  metriquesSimulation: null,
  categorieSimuleeId: null,
  messageRetour: null,
  erreur: null
};

function arrondir2(val) {
  return Math.round(val * 100) / 100;
}

/**
 * Exécute la politique à seuil F09 (alignée sur ReapprovisionnementService.java)
 * en cas de repli si Spring Security bloque les requêtes POST sans jeton CSRF.
 */
function evaluerLocalement(categories, params) {
  return categories
    .map(cat => {
      const anomalies = [];
      let sPhys = Number(cat.stockPhysique) || 0;
      if (sPhys < 0) {
        anomalies.push(`STOCK_NEGATIF_CORRIGE (${sPhys} -> 0)`);
        sPhys = 0;
      }
      const sTransit = Math.max(0, Number(cat.stockEnTransit) || 0);
      const positionStockNette = sPhys + sTransit;

      const d = Math.max(0, Number(cat.demandeMoyenneJour) || 0);
      let sigmaD = Math.max(0, Number(cat.ecartTypeDemande) || 0);
      const l = (Number(cat.delaiCollecteJours) || 0) <= 0 ? 1.0 : Number(cat.delaiCollecteJours);
      const sigmaL = Math.max(0, Number(cat.ecartTypeDelai) || 0);
      const z = Number(params.coefficientServiceZ) || 1.65;

      if (sigmaL > 0.5 * l) {
        anomalies.push('DELAI_FORTEMENT_VARIABLE');
      }

      if ((Number(cat.joursHistorique) || 0) < params.joursHistoriqueMin) {
        anomalies.push(`HISTORIQUE_INSUFFISANT (${cat.joursHistorique}j)`);
        const seuilDef = params.seuilDefautSansHistorique;
        let declencher = positionStockNette <= seuilDef;
        let qte = 0;
        if (declencher) {
          let cible = seuilDef + params.quantiteDefautSansHistorique;
          if (params.stockMax !== null && params.stockMax !== undefined) {
            cible = Math.min(cible, params.stockMax);
          }
          qte = Math.max(0, cible - positionStockNette);
          if (qte === 0) declencher = false;
        }
        const score = !declencher
          ? 0
          : (seuilDef <= 0 ? 1 : Math.min(1, Math.max(0, (seuilDef - positionStockNette) / seuilDef)));
        return {
          categorieId: cat.categorieId,
          declencherCollecte: declencher,
          positionStockNette,
          stockSecurite: 0,
          seuilCommande: seuilDef,
          quantiteACollecter: qte,
          scorePriorite: arrondir2(score),
          modeCalcul: 'DEMARRAGE_A_FROID',
          anomalies
        };
      }

      let modeCalcul = 'NOMINAL';
      const p0 = Number(cat.proportionJoursSansDemande) || 0;
      if (d > 0 && p0 >= 0.5 && p0 < 1.0) {
        modeCalcul = 'DEMANDE_INTERMITTENTE';
        anomalies.push('DEMANDE_INTERMITTENTE_DETECTEE');
        const demandeActive = d / (1.0 - p0);
        sigmaD = Math.max(sigmaD, demandeActive * 0.5);
      }

      const varianceCombinee = (l * sigmaD * sigmaD) + (d * d * sigmaL * sigmaL);
      const stockSecurite = z * Math.sqrt(Math.max(0, varianceCombinee));
      const seuilCommande = (d * l) + stockSecurite;

      let declencher = (d > 0) && (positionStockNette <= seuilCommande);
      let quantiteACollecter = 0;
      if (declencher) {
        let niveauCible = Math.ceil(seuilCommande + (d * 3.0));
        if (params.stockMax !== null && params.stockMax !== undefined) {
          niveauCible = Math.min(niveauCible, params.stockMax);
        }
        quantiteACollecter = Math.max(0, niveauCible - positionStockNette);
        if (quantiteACollecter === 0) declencher = false;
      }

      const scorePriorite = !declencher
        ? 0
        : (seuilCommande <= 0 ? 1 : Math.min(1, Math.max(0, (seuilCommande - positionStockNette) / seuilCommande)));

      return {
        categorieId: cat.categorieId,
        declencherCollecte: declencher,
        positionStockNette,
        stockSecurite: arrondir2(stockSecurite),
        seuilCommande: arrondir2(seuilCommande),
        quantiteACollecter,
        scorePriorite: arrondir2(scorePriorite),
        modeCalcul,
        anomalies
      };
    })
    .sort((a, b) => {
      if (a.declencherCollecte !== b.declencherCollecte) {
        return a.declencherCollecte ? -1 : 1;
      }
      return b.scorePriorite - a.scorePriorite;
    });
}

/**
 * Simule la politique F09 sur 30 jours (alignée sur SimulateurEvaluationService.java)
 * en cas de repli si le POST est bloqué.
 */
function simulerLocalement(cat, params) {
  const horizon = 30;
  let stockPhysique = Math.max(0, Number(cat.stockPhysique) || 0);
  let stockEnTransit = Math.max(0, Number(cat.stockEnTransit) || 0);
  const delaiJours = Math.max(1, Math.round(Number(cat.delaiCollecteJours) || 1));

  const arrivages = {};
  if (stockEnTransit > 0) {
    arrivages[delaiJours] = stockEnTransit;
  }

  let joursRupture = 0;
  let sommeStock = 0;
  let demandeTotale = 0;
  let demandeNonSatisfaite = 0;
  let volumeTotalEntree = stockPhysique + stockEnTransit;
  let nbCollectes = 0;

  for (let jour = 0; jour < horizon; jour++) {
    const recu = arrivages[jour] || 0;
    if (recu > 0) {
      stockPhysique += recu;
      stockEnTransit = Math.max(0, stockEnTransit - recu);
    }

    let demandeJour = 0;
    if (((jour * 37) % 100) / 100.0 >= cat.proportionJoursSansDemande) {
      const variation = Math.sin(jour) * cat.ecartTypeDemande;
      demandeJour = Math.max(0, Math.round(cat.demandeMoyenneJour + variation));
    }

    demandeTotale += demandeJour;
    if (demandeJour > 0) {
      if (stockPhysique >= demandeJour) {
        stockPhysique -= demandeJour;
      } else {
        joursRupture++;
        demandeNonSatisfaite += (demandeJour - stockPhysique);
        stockPhysique = 0;
      }
    }

    sommeStock += stockPhysique;

    const etatJour = {
      ...cat,
      stockPhysique,
      stockEnTransit,
      joursHistorique: (Number(cat.joursHistorique) || 0) + jour
    };
    const [decision] = evaluerLocalement([etatJour], params);

    if (decision.declencherCollecte && decision.quantiteACollecter > 0) {
      nbCollectes++;
      const qte = decision.quantiteACollecter;
      const jourArrivee = jour + delaiJours;
      arrivages[jourArrivee] = (arrivages[jourArrivee] || 0) + qte;
      stockEnTransit += qte;
      volumeTotalEntree += qte;
    }
  }

  const arrondir3 = v => Math.round(v * 1000) / 1000;
  return {
    categorieId: cat.categorieId,
    horizonJours: horizon,
    tauxRuptureJours: arrondir3(joursRupture / horizon),
    tauxDemandeNonSatisfaite: arrondir3(demandeTotale > 0 ? demandeNonSatisfaite / demandeTotale : 0),
    stockMoyen: arrondir3(sommeStock / horizon),
    objetsInutilisesFinPeriode: stockPhysique,
    tauxObjetsInutilises: arrondir3(volumeTotalEntree > 0 ? stockPhysique / volumeTotalEntree : 0),
    nombreCollectesDeclenchees: nbCollectes
  };
}

async function executerSimulation(categorieId) {
  const cat = etatF09.categories.find(c => c.categorieId === categorieId);
  if (!cat) return;

  const demandes30j = Array.from({ length: 30 }, (_, i) => {
    if (((i * 37) % 100) / 100.0 < cat.proportionJoursSansDemande) return 0;
    const variation = Math.sin(i) * cat.ecartTypeDemande;
    return Math.max(0, Math.round(cat.demandeMoyenneJour + variation));
  });

  try {
    const res = await fetch(`${API_BASE}/simuler`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        etatInitial: cat,
        demandesJournalieres: demandes30j,
        parametres: etatF09.parametres
      })
    });

    if (res.ok) {
      etatF09.metriquesSimulation = await res.json();
    } else {
      etatF09.metriquesSimulation = simulerLocalement(cat, etatF09.parametres);
    }
  } catch (_) {
    etatF09.metriquesSimulation = simulerLocalement(cat, etatF09.parametres);
  }

  etatF09.categorieSimuleeId = categorieId;
}

async function chargerDemoF09(conteneur) {
  const res = await fetch(`${API_BASE}/demo`);
  if (!res.ok) {
    throw new Error(`Erreur serveur (${res.status}) sur ${API_BASE}/demo`);
  }
  const data = await res.json();
  etatF09.parametres = data.parametres;
  etatF09.categories = data.categories;
  etatF09.decisions = data.decisions;
  etatF09.metriquesSimulation = null;
  etatF09.categorieSimuleeId = null;
  etatF09.messageRetour = null;
  etatF09.erreur = null;
  afficherEcranF09(conteneur);
}

async function recalculerF09(conteneur) {
  try {
    etatF09.erreur = null;
    const zInput = conteneur.querySelector('#f09-param-z');
    const maxInput = conteneur.querySelector('#f09-param-max');

    etatF09.parametres.coefficientServiceZ = parseFloat(zInput.value) || 1.65;
    const maxVal = maxInput.value.trim();
    etatF09.parametres.stockMax = maxVal !== '' ? parseInt(maxVal, 10) : null;

    conteneur.querySelectorAll('.f09-input-stock').forEach(input => {
      const cat = etatF09.categories.find(c => c.categorieId === input.dataset.id);
      if (cat) {
        const val = parseInt(input.value, 10);
        cat.stockPhysique = Number.isNaN(val) ? 0 : val;
      }
    });

    const res = await fetch(`${API_BASE}/evaluer`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        categories: etatF09.categories,
        parametres: etatF09.parametres
      })
    });

    if (res.ok) {
      etatF09.decisions = await res.json();
    } else {
      etatF09.decisions = evaluerLocalement(etatF09.categories, etatF09.parametres);
    }

    // Met aussi à jour l'encart de simulation s'il est ouvert
    if (etatF09.categorieSimuleeId) {
      await executerSimulation(etatF09.categorieSimuleeId);
    }

    const libelleMax = etatF09.parametres.stockMax !== null
      ? `plafond = ${etatF09.parametres.stockMax}`
      : 'sans plafond';
    const suffixeSimu = etatF09.categorieSimuleeId ? ' et simulation actualisée' : '';
    etatF09.messageRetour = `Seuils recalculés${suffixeSimu} (Z = ${etatF09.parametres.coefficientServiceZ}, ${libelleMax}).`;
    afficherEcranF09(conteneur);
  } catch (err) {
    etatF09.erreur = `Erreur lors du recalcul : ${err.message}`;
    afficherEcranF09(conteneur);
  }
}

async function lancerSimulationCategorie(conteneur, categorieId) {
  etatF09.erreur = null;
  await executerSimulation(categorieId);
  afficherEcranF09(conteneur);
}

function formaterMode(mode) {
  const config = {
    NOMINAL: { label: 'Nominal', style: 'background:#e0f2fe;color:#0369a1;' },
    DEMARRAGE_A_FROID: { label: 'Démarrage à froid', style: 'background:#fef3c7;color:#92400e;' },
    DEMANDE_INTERMITTENTE: { label: 'Demande intermittente', style: 'background:#f3e8ff;color:#6b21a8;' }
  };
  const item = config[mode] || { label: mode, style: 'background:#f1f5f9;color:#334155;' };
  return `<span style="display:inline-block;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:600;${item.style}">${item.label}</span>`;
}

function formaterAnomalie(code) {
  if (code.startsWith('STOCK_NEGATIF_CORRIGE')) {
    return code.replace('STOCK_NEGATIF_CORRIGE', 'Stock négatif corrigé');
  }
  if (code.startsWith('HISTORIQUE_INSUFFISANT')) {
    return code.replace('HISTORIQUE_INSUFFISANT', 'Historique court');
  }
  const libelles = {
    DELAI_FORTEMENT_VARIABLE: 'Délai très variable',
    DEMANDE_INTERMITTENTE_DETECTEE: 'Demande irrégulière'
  };
  return libelles[code] || code;
}

function badgePriorite(score) {
  const pct = Math.round(score * 100);
  let style = 'background:#f1f5f9;color:#475569;';
  if (pct >= 70) style = 'background:#fee2e2;color:#b91c1c;';
  else if (pct > 0) style = 'background:#ffedd5;color:#c2410c;';
  return `<span style="display:inline-block;padding:3px 8px;border-radius:6px;font-weight:700;font-size:0.85em;${style}">${pct} %</span>`;
}

function afficherEcranF09(conteneur) {
  const catParId = Object.fromEntries(etatF09.categories.map(c => [c.categorieId, c]));
  const zActuel = Number(etatF09.parametres.coefficientServiceZ);
  const libellePlafond = etatF09.parametres.stockMax !== null
    ? `plafond = ${etatF09.parametres.stockMax}`
    : 'sans plafond';

  conteneur.innerHTML = `
    <div style="padding:12px 18px;font-family:system-ui,sans-serif;max-width:100%;box-sizing:border-box;">
      <div style="display:flex;justify-content:space-between;align-items:center;gap:12px;margin-bottom:12px;">
        <div>
          <h2 style="margin:0;font-size:1.25em;">F09 — Réapprovisionnement intelligent du stock</h2>
          <p style="margin:2px 0 0;color:#64748b;font-size:0.86em;">Politique à seuil dynamique • Complexité O(1) par catégorie</p>
        </div>
        <button id="f09-btn-demo" style="padding:7px 13px;background:#0f172a;color:#fff;border:none;border-radius:6px;cursor:pointer;font-size:0.85em;">
          Réinitialiser la démo
        </button>
      </div>

      ${etatF09.erreur ? `
        <div style="padding:10px 14px;margin-bottom:12px;background:#fee2e2;color:#b91c1c;border-radius:6px;font-size:0.86em;">
          <strong>Attention :</strong> ${etatF09.erreur}
        </div>
      ` : ''}

      <!-- Barre de paramètres -->
      <div style="display:flex;flex-wrap:wrap;gap:14px;align-items:end;background:#f8fafc;padding:12px 14px;border-radius:8px;border:1px solid #e2e8f0;margin-bottom:14px;">
        <div>
          <label style="display:block;font-size:0.8em;font-weight:600;margin-bottom:4px;">Niveau de service (Z)</label>
          <select id="f09-param-z" style="padding:6px 10px;border-radius:6px;border:1px solid #cbd5e1;background:#fff;">
            <option value="1.28" ${zActuel === 1.28 ? 'selected' : ''}>90 % (Z = 1.28)</option>
            <option value="1.65" ${zActuel === 1.65 ? 'selected' : ''}>95 % (Z = 1.65)</option>
            <option value="2.33" ${zActuel === 2.33 ? 'selected' : ''}>99 % (Z = 2.33)</option>
          </select>
        </div>
        <div>
          <label style="display:block;font-size:0.8em;font-weight:600;margin-bottom:4px;">Plafond anti-surplus (Stock Max)</label>
          <input id="f09-param-max" type="text" inputmode="numeric" value="${etatF09.parametres.stockMax ?? ''}" placeholder="Illimité"
                 style="padding:6px 10px;width:100px;border-radius:6px;border:1px solid #cbd5e1;" />
        </div>
        <button id="f09-btn-recalculer" style="padding:7px 16px;background:#15803d;color:#fff;border:none;border-radius:6px;cursor:pointer;font-weight:600;">
          Recalculer les seuils
        </button>
        ${etatF09.messageRetour ? `
          <span style="font-size:0.84em;color:#15803d;font-weight:600;padding-bottom:6px;">
            ✓ ${etatF09.messageRetour}
          </span>
        ` : ''}
      </div>

      <!-- Tableau compact -->
      <div style="border:1px solid #e2e8f0;border-radius:8px;margin-bottom:14px;background:#fff;">
        <table style="width:100%;border-collapse:collapse;text-align:left;font-size:0.85em;">
          <thead style="background:#f1f5f9;border-bottom:1px solid #e2e8f0;">
            <tr>
              <th style="padding:9px 8px;">Catégorie</th>
              <th style="padding:9px 8px;">Stock phys.</th>
              <th style="padding:9px 8px;">Stock net</th>
              <th style="padding:9px 8px;">Sécurité (SS)</th>
              <th style="padding:9px 8px;">Seuil (s)</th>
              <th style="padding:9px 8px;">Décision</th>
              <th style="padding:9px 8px;">À collecter</th>
              <th style="padding:9px 8px;">Priorité</th>
              <th style="padding:9px 8px;">Diagnostic</th>
              <th style="padding:9px 8px;">Test</th>
            </tr>
          </thead>
          <tbody>
            ${etatF09.decisions.map(d => {
              const cat = catParId[d.categorieId] || {};
              return `
                <tr style="border-bottom:1px solid #e2e8f0;">
                  <td style="padding:8px;font-weight:600;">${cat.nomCategorie || d.categorieId}</td>
                  <td style="padding:8px;">
                    <input class="f09-input-stock" data-id="${d.categorieId}" type="text" inputmode="numeric" value="${cat.stockPhysique ?? 0}"
                           style="width:46px;padding:4px;border:1px solid #cbd5e1;border-radius:4px;text-align:center;" />
                  </td>
                  <td style="padding:8px;font-weight:600;">${d.positionStockNette}</td>
                  <td style="padding:8px;">${d.stockSecurite}</td>
                  <td style="padding:8px;font-weight:600;">${d.seuilCommande}</td>
                  <td style="padding:8px;">
                    ${d.declencherCollecte
                      ? '<span style="display:inline-block;background:#fee2e2;color:#b91c1c;padding:3px 8px;border-radius:6px;font-weight:600;">À collecter</span>'
                      : '<span style="display:inline-block;background:#dcfce7;color:#15803d;padding:3px 8px;border-radius:6px;font-weight:600;">Stock OK</span>'}
                  </td>
                  <td style="padding:8px;font-weight:700;font-size:1.05em;">${d.quantiteACollecter > 0 ? '+' + d.quantiteACollecter : '-'}</td>
                  <td style="padding:8px;">${badgePriorite(d.scorePriorite)}</td>
                  <td style="padding:8px;">
                    ${formaterMode(d.modeCalcul)}
                    ${(d.anomalies || []).map(a => `<div style="font-size:0.78em;color:#b45309;margin-top:2px;">⚠ ${formaterAnomalie(a)}</div>`).join('')}
                  </td>
                  <td style="padding:8px;">
                    <button class="f09-btn-simuler" data-id="${d.categorieId}"
                            style="padding:5px 8px;border:1px solid #cbd5e1;background:#fff;border-radius:6px;cursor:pointer;white-space:nowrap;">
                      Simuler 30j
                    </button>
                  </td>
                </tr>
              `;
            }).join('')}
          </tbody>
        </table>
      </div>

      <!-- Résultat de la simulation sur 30 jours -->
      ${etatF09.metriquesSimulation ? `
        <div style="background:#f8fafc;border:1px solid #cbd5e1;border-radius:8px;padding:14px;">
          <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;">
            <h3 style="margin:0;font-size:1em;">
              Métriques de simulation (30 jours) — ${(catParId[etatF09.categorieSimuleeId] || {}).nomCategorie || ''}
            </h3>
            <span style="font-size:0.8em;color:#64748b;">Paramètres actifs : Z = ${zActuel}, ${libellePlafond}</span>
          </div>
          <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:10px;">
            <div style="background:#fff;padding:10px;border-radius:6px;border:1px solid #e2e8f0;">
              <div style="font-size:0.78em;color:#64748b;">Taux de rupture</div>
              <div style="font-size:1.3em;font-weight:700;color:#dc2626;">${(etatF09.metriquesSimulation.tauxRuptureJours * 100).toFixed(1)} %</div>
            </div>
            <div style="background:#fff;padding:10px;border-radius:6px;border:1px solid #e2e8f0;">
              <div style="font-size:0.78em;color:#64748b;">Stock moyen</div>
              <div style="font-size:1.3em;font-weight:700;color:#0f172a;">${etatF09.metriquesSimulation.stockMoyen} unités</div>
            </div>
            <div style="background:#fff;padding:10px;border-radius:6px;border:1px solid #e2e8f0;">
              <div style="font-size:0.78em;color:#64748b;">Objets inutilisés (fin)</div>
              <div style="font-size:1.3em;font-weight:700;color:#d97706;">${etatF09.metriquesSimulation.objetsInutilisesFinPeriode} (${(etatF09.metriquesSimulation.tauxObjetsInutilises * 100).toFixed(1)} %)</div>
            </div>
            <div style="background:#fff;padding:10px;border-radius:6px;border:1px solid #e2e8f0;">
              <div style="font-size:0.78em;color:#64748b;">Collectes déclenchées</div>
              <div style="font-size:1.3em;font-weight:700;color:#15803d;">${etatF09.metriquesSimulation.nombreCollectesDeclenchees}</div>
            </div>
          </div>
        </div>
      ` : ''}
    </div>
  `;

  conteneur.querySelector('#f09-btn-demo').addEventListener('click', () => chargerDemoF09(conteneur));
  conteneur.querySelector('#f09-btn-recalculer').addEventListener('click', () => recalculerF09(conteneur));
  conteneur.querySelector('#f09-param-z').addEventListener('change', () => recalculerF09(conteneur));
  conteneur.querySelector('#f09-param-max').addEventListener('change', () => recalculerF09(conteneur));
  conteneur.querySelectorAll('.f09-input-stock').forEach(input => {
    input.addEventListener('change', () => recalculerF09(conteneur));
  });
  conteneur.querySelectorAll('.f09-btn-simuler').forEach(btn => {
    btn.addEventListener('click', () => lancerSimulationCategorie(conteneur, btn.dataset.id));
  });
}

export async function afficher(conteneur) {
  try {
    await chargerDemoF09(conteneur);
  } catch (err) {
    conteneur.innerHTML = `
      <div style="padding:20px;color:#b91c1c;background:#fee2e2;border-radius:8px;">
        <strong>Impossible de charger l'écran F09 :</strong> ${err.message}
      </div>
    `;
  }
}