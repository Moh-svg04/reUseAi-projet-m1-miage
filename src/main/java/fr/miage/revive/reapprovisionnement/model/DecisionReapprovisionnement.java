package fr.miage.revive.reapprovisionnement.model;

import java.util.Collections;
import java.util.List;

public class DecisionReapprovisionnement {
    private final String categorieId;
    private final boolean declencherCollecte;
    private final int positionStockNette;
    private final double stockSecurite;
    private final double seuilCommande;
    private final int quantiteACollecter;
    private final double scorePriorite;
    private final String modeCalcul; // NOMINAL, DEMARRAGE_A_FROID, DEMANDE_INTERMITTENTE
    private final List<String> anomalies;

    public DecisionReapprovisionnement(
            String categorieId,
            boolean declencherCollecte,
            int positionStockNette,
            double stockSecurite,
            double seuilCommande,
            int quantiteACollecter,
            double scorePriorite,
            List<String> anomalies) {
        this(categorieId, declencherCollecte, positionStockNette, stockSecurite,
             seuilCommande, quantiteACollecter, scorePriorite, "NOMINAL", anomalies);
    }

    public DecisionReapprovisionnement(
            String categorieId,
            boolean declencherCollecte,
            int positionStockNette,
            double stockSecurite,
            double seuilCommande,
            int quantiteACollecter,
            double scorePriorite,
            String modeCalcul,
            List<String> anomalies) {
        this.categorieId = categorieId;
        this.declencherCollecte = declencherCollecte;
        this.positionStockNette = positionStockNette;
        this.stockSecurite = stockSecurite;
        this.seuilCommande = seuilCommande;
        this.quantiteACollecter = quantiteACollecter;
        this.scorePriorite = scorePriorite;
        this.modeCalcul = modeCalcul;
        this.anomalies = Collections.unmodifiableList(anomalies);
    }

    public String getCategorieId() { return categorieId; }
    public boolean isDeclencherCollecte() { return declencherCollecte; }
    public int getPositionStockNette() { return positionStockNette; }
    public double getStockSecurite() { return stockSecurite; }
    public double getSeuilCommande() { return seuilCommande; }
    public int getQuantiteACollecter() { return quantiteACollecter; }
    public double getScorePriorite() { return scorePriorite; }
    public String getModeCalcul() { return modeCalcul; }
    public List<String> getAnomalies() { return anomalies; }
}