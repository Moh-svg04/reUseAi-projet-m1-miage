package fr.miage.revive.reapprovisionnement.service;

import fr.miage.revive.reapprovisionnement.model.DecisionReapprovisionnement;
import fr.miage.revive.reapprovisionnement.model.EtatStockCategorie;
import fr.miage.revive.reapprovisionnement.model.MetriquesEvaluation;
import fr.miage.revive.reapprovisionnement.model.ParametresPolitique;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class SimulateurEvaluationService {

    private final ReapprovisionnementService reapprovisionnementService;

    public SimulateurEvaluationService(ReapprovisionnementService reapprovisionnementService) {
        this.reapprovisionnementService = reapprovisionnementService;
    }

    /**
     * Simule la politique F09 jour par jour sur une série de demandes et calcule les 4 métriques.
     * Complexité : O(T) où T est le nombre de jours simulés.
     */
    public MetriquesEvaluation simulerSurHistorique(
            EtatStockCategorie etatInitial,
            List<Integer> demandesJournalieres,
            ParametresPolitique params) {

        int horizon = demandesJournalieres.size();
        if (horizon == 0) {
            return new MetriquesEvaluation(
                    etatInitial.getCategorieId(), 0, 0.0, 0.0,
                    etatInitial.getStockPhysique(), etatInitial.getStockPhysique(), 0.0, 0);
        }

        int stockPhysique = Math.max(0, etatInitial.getStockPhysique());
        int stockEnTransit = Math.max(0, etatInitial.getStockEnTransit());
        int delaiJours = Math.max(1, (int) Math.round(etatInitial.getDelaiCollecteJours()));

        // Planification des arrivages futurs : jourArrivee -> quantite
        Map<Integer, Integer> arrivagesPlanifies = new HashMap<>();
        if (stockEnTransit > 0) {
            arrivagesPlanifies.put(delaiJours, stockEnTransit);
        }

        int joursRupture = 0;
        long sommeStockJournalier = 0;
        long demandeTotale = 0;
        long demandeNonSatisfaite = 0;
        long volumeTotalEntree = stockPhysique + stockEnTransit;
        int nombreCollectesDeclenchees = 0;

        for (int jour = 0; jour < horizon; jour++) {
            // 1. Réception des collectes qui arrivent aujourd'hui
            int quantiteRecue = arrivagesPlanifies.getOrDefault(jour, 0);
            if (quantiteRecue > 0) {
                stockPhysique += quantiteRecue;
                stockEnTransit = Math.max(0, stockEnTransit - quantiteRecue);
            }

            // 2. Traitement de la demande du jour
            int demandeDuJour = Math.max(0, demandesJournalieres.get(jour));
            demandeTotale += demandeDuJour;

            if (demandeDuJour > 0) {
                if (stockPhysique >= demandeDuJour) {
                    stockPhysique -= demandeDuJour;
                } else {
                    joursRupture++;
                    demandeNonSatisfaite += (demandeDuJour - stockPhysique);
                    stockPhysique = 0;
                }
            }

            // 3. Relevé du stock en fin de journée
            sommeStockJournalier += stockPhysique;

            // 4. Évaluation de la politique à seuil F09
            EtatStockCategorie etatCourant = new EtatStockCategorie(
                    etatInitial.getCategorieId(),
                    etatInitial.getNomCategorie(),
                    stockPhysique,
                    stockEnTransit,
                    etatInitial.getDemandeMoyenneJour(),
                    etatInitial.getEcartTypeDemande(),
                    etatInitial.getDelaiCollecteJours(),
                    etatInitial.getEcartTypeDelai(),
                    etatInitial.getJoursHistorique() + jour,
                    etatInitial.getProportionJoursSansDemande()
            );

            DecisionReapprovisionnement decision =
                    reapprovisionnementService.evaluerCategorie(etatCourant, params);

            if (decision.isDeclencherCollecte() && decision.getQuantiteACollecter() > 0) {
                nombreCollectesDeclenchees++;
                int qte = decision.getQuantiteACollecter();
                int jourArrivee = jour + delaiJours;
                arrivagesPlanifies.merge(jourArrivee, qte, Integer::sum);
                stockEnTransit += qte;
                volumeTotalEntree += qte;
            }
        }

        // Calcul final des 4 métriques
        double tauxRuptureJours = (double) joursRupture / horizon;
        double tauxDemandeNonSatisfaite = demandeTotale > 0
                ? (double) demandeNonSatisfaite / demandeTotale
                : 0.0;
        double stockMoyen = (double) sommeStockJournalier / horizon;
        int objetsInutilises = stockPhysique;
        double tauxObjetsInutilises = volumeTotalEntree > 0
                ? (double) objetsInutilises / volumeTotalEntree
                : 0.0;

        return new MetriquesEvaluation(
                etatInitial.getCategorieId(),
                horizon,
                arrondir(tauxRuptureJours),
                arrondir(tauxDemandeNonSatisfaite),
                arrondir(stockMoyen),
                objetsInutilises,
                arrondir(tauxObjetsInutilises),
                nombreCollectesDeclenchees
        );
    }

    private double arrondir(double val) {
        return Math.round(val * 1000.0) / 1000.0;
    }
}