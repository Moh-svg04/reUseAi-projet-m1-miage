package fr.miage.revive.reapprovisionnement.service;
import fr.miage.revive.reapprovisionnement.model.EtatStockCategorie;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class StockSanitizer {

    public static class ResultatAssainissement {
        private final EtatStockCategorie etatAssaini;
        private final int positionStockNette;
        private final List<String> anomalies;

        public ResultatAssainissement(
                EtatStockCategorie etatAssaini,
                int positionStockNette,
                List<String> anomalies) {
            this.etatAssaini = etatAssaini;
            this.positionStockNette = positionStockNette;
            this.anomalies = Collections.unmodifiableList(anomalies);
        }

        public EtatStockCategorie getEtatAssaini() { return etatAssaini; }
        public int getPositionStockNette() { return positionStockNette; }
        public List<String> getAnomalies() { return anomalies; }
    }

    /**
     * Nettoie les valeurs aberrantes d'une catégorie et calcule la position de stock nette.
     * Complexité : O(1).
     */
    public ResultatAssainissement assainir(EtatStockCategorie brut) {
        List<String> anomalies = new ArrayList<>();

        // 1. Cas limite : stock physique négatif dû à une erreur de saisie/synchro
        int stockPhysiqueSain = brut.getStockPhysique();
        if (stockPhysiqueSain < 0) {
            anomalies.add("STOCK_NEGATIF_CORRIGE (" + stockPhysiqueSain + " -> 0)");
            stockPhysiqueSain = 0;
        }

        // 2. Sécurisation du stock déjà en cours de collecte (transit)
        int stockTransitSain = brut.getStockEnTransit();
        if (stockTransitSain < 0) {
            anomalies.add("TRANSIT_NEGATIF_CORRIGE (" + stockTransitSain + " -> 0)");
            stockTransitSain = 0;
        }

        // 3. Sécurisation de la demande et des écarts-types
        double demandeSaine = Math.max(0.0, brut.getDemandeMoyenneJour());
        double ecartDemandeSain = Math.max(0.0, brut.getEcartTypeDemande());

        // 4. Sécurisation du délai de collecte (doit être strictement positif)
        double delaiSain = brut.getDelaiCollecteJours();
        if (delaiSain <= 0.0) {
            anomalies.add("DELAI_INVALIDE_CORRIGE (" + delaiSain + " -> 1.0)");
            delaiSain = 1.0;
        }
        double ecartDelaiSain = Math.max(0.0, brut.getEcartTypeDelai());

        // 5. Bornage des métadonnées d'historique
        int joursHistoriqueSain = Math.max(0, brut.getJoursHistorique());
        double propSansDemandeSaine = Math.min(1.0, Math.max(0.0, brut.getProportionJoursSansDemande()));

        // 6. Position de stock nette = stock disponible + collectes déjà planifiées
        int positionStockNette = stockPhysiqueSain + stockTransitSain;

        EtatStockCategorie etatAssaini = new EtatStockCategorie(
                brut.getCategorieId(),
                brut.getNomCategorie(),
                stockPhysiqueSain,
                stockTransitSain,
                demandeSaine,
                ecartDemandeSain,
                delaiSain,
                ecartDelaiSain,
                joursHistoriqueSain,
                propSansDemandeSaine
        );

        return new ResultatAssainissement(etatAssaini, positionStockNette, anomalies);
    }
}
