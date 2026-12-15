package fr.miage.revive.reapprovisionnement.service;

import fr.miage.revive.reapprovisionnement.model.DecisionReapprovisionnement;
import fr.miage.revive.reapprovisionnement.model.EtatStockCategorie;
import fr.miage.revive.reapprovisionnement.model.ParametresPolitique;
import fr.miage.revive.reapprovisionnement.service.StockSanitizer.ResultatAssainissement;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class ReapprovisionnementService {

    private static final double JOURS_COUVERTURE_CIBLE = 3.0;
    private static final double SEUIL_DEMANDE_INTERMITTENTE = 0.50; // 50 % de jours sans demande
    private static final double SEUIL_VARIABILITE_DELAI = 0.50;     // sigma_L > 50 % de L
    private final StockSanitizer sanitizer;

    public ReapprovisionnementService() {
        this.sanitizer = new StockSanitizer();
    }

    /**
     * Évalue une catégorie selon la politique à seuil avec gestion complète des cas limites.
     * Complexité : O(1).
     */
    public DecisionReapprovisionnement evaluerCategorie(
            EtatStockCategorie brut,
            ParametresPolitique params) {

        // 1. Assainissement (corrige notamment les stocks négatifs)
        ResultatAssainissement assaini = sanitizer.assainir(brut);
        EtatStockCategorie etat = assaini.getEtatAssaini();
        int positionStockNette = assaini.getPositionStockNette();
        List<String> anomalies = new ArrayList<>(assaini.getAnomalies());

        // Alerte si le délai de collecte est très instable
        if (etat.getEcartTypeDelai() > SEUIL_VARIABILITE_DELAI * etat.getDelaiCollecteJours()) {
            anomalies.add("DELAI_FORTEMENT_VARIABLE");
        }

        // 2. Cas limite A : Absence d'historique suffisant (Démarrage à froid)
        if (etat.getJoursHistorique() < params.getJoursHistoriqueMin()) {
            return evaluerModeDemarrageAFroid(etat, positionStockNette, params, anomalies);
        }

        double d = etat.getDemandeMoyenneJour();
        double sigmaD = etat.getEcartTypeDemande();
        double l = etat.getDelaiCollecteJours();
        double sigmaL = etat.getEcartTypeDelai();
        double z = params.getCoefficientServiceZ();
        String modeCalcul = "NOMINAL";

        // 3. Cas limite B : Demande intermittente (beaucoup de jours sans sortie de stock)
        double p0 = etat.getProportionJoursSansDemande();
        if (d > 0.0 && p0 >= SEUIL_DEMANDE_INTERMITTENTE && p0 < 1.0) {
            modeCalcul = "DEMANDE_INTERMITTENTE";
            anomalies.add("DEMANDE_INTERMITTENTE_DETECTEE");
            // Intensité réelle les jours où une demande survient (approche Croston)
            double demandeActive = d / (1.0 - p0);
            sigmaD = Math.max(sigmaD, demandeActive * 0.5);
        }

        // 4. Calcul du stock de sécurité et du seuil de commande
        double varianceCombinee = (l * sigmaD * sigmaD) + (d * d * sigmaL * sigmaL);
        double stockSecurite = z * Math.sqrt(Math.max(0.0, varianceCombinee));
        double seuilCommande = (d * l) + stockSecurite;

        // 5. Décision et quantité cible plafonnée par stockMax
        boolean declencher = (d > 0.0) && (positionStockNette <= seuilCommande);
        int quantiteACollecter = 0;

        if (declencher) {
            int niveauCible = (int) Math.ceil(seuilCommande + (d * JOURS_COUVERTURE_CIBLE));
            if (params.getStockMax() != null) {
                niveauCible = Math.min(niveauCible, params.getStockMax());
            }
            quantiteACollecter = Math.max(0, niveauCible - positionStockNette);
            if (quantiteACollecter == 0) {
                declencher = false;
            }
        }

        double scorePriorite = calculerScorePriorite(declencher, positionStockNette, seuilCommande);

        return new DecisionReapprovisionnement(
                etat.getCategorieId(),
                declencher,
                positionStockNette,
                arrondir2Decimales(stockSecurite),
                arrondir2Decimales(seuilCommande),
                quantiteACollecter,
                arrondir2Decimales(scorePriorite),
                modeCalcul,
                anomalies
        );
    }

    /**
     * Repli déterministe lorsque l'historique est trop court pour estimer la variance.
     */
    private DecisionReapprovisionnement evaluerModeDemarrageAFroid(
            EtatStockCategorie etat,
            int positionStockNette,
            ParametresPolitique params,
            List<String> anomalies) {

        anomalies.add("HISTORIQUE_INSUFFISANT (" + etat.getJoursHistorique() + "j)");
        double seuilDefaut = params.getSeuilDefautSansHistorique();
        boolean declencher = positionStockNette <= seuilDefaut;
        int quantite = 0;

        if (declencher) {
            int cible = (int) seuilDefaut + params.getQuantiteDefautSansHistorique();
            if (params.getStockMax() != null) {
                cible = Math.min(cible, params.getStockMax());
            }
            quantite = Math.max(0, cible - positionStockNette);
            if (quantite == 0) {
                declencher = false;
            }
        }

        double scorePriorite = calculerScorePriorite(declencher, positionStockNette, seuilDefaut);

        return new DecisionReapprovisionnement(
                etat.getCategorieId(),
                declencher,
                positionStockNette,
                0.0,
                seuilDefaut,
                quantite,
                arrondir2Decimales(scorePriorite),
                "DEMARRAGE_A_FROID",
                anomalies
        );
    }

    /**
     * Évalue c catégories (O(c)) et trie par urgence décroissante.
     */
    public List<DecisionReapprovisionnement> evaluerToutesCategories(
            List<EtatStockCategorie> categories,
            ParametresPolitique params) {
        return categories.stream()
                .map(cat -> evaluerCategorie(cat, params))
                .sorted(Comparator
                        .comparing(DecisionReapprovisionnement::isDeclencherCollecte).reversed()
                        .thenComparing(Comparator.comparingDouble(DecisionReapprovisionnement::getScorePriorite).reversed()))
                .collect(Collectors.toList());
    }

    private double calculerScorePriorite(boolean declencher, int positionStockNette, double seuilCommande) {
        if (!declencher) {
            return 0.0;
        }
        if (seuilCommande <= 0.0) {
            return 1.0;
        }
        double urgence = (seuilCommande - positionStockNette) / seuilCommande;
        return Math.min(1.0, Math.max(0.0, urgence));
    }

    private double arrondir2Decimales(double valeur) {
        return Math.round(valeur * 100.0) / 100.0;
    }
}