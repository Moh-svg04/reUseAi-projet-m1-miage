package fr.miage.revive.reapprovisionnement.model;

public class ParametresPolitique {
    private final double coefficientServiceZ;       // Ex: 1.65 pour ~95 % de taux de service
    private final Integer stockMax;                 // Plafond anti-surplus (null si illimité)
    private final int joursHistoriqueMin;           // Seuil de déclenchement du mode démarrage à froid
    private final int seuilDefautSansHistorique;
    private final int quantiteDefautSansHistorique;

    public ParametresPolitique(
            double coefficientServiceZ,
            Integer stockMax,
            int joursHistoriqueMin,
            int seuilDefautSansHistorique,
            int quantiteDefautSansHistorique) {
        this.coefficientServiceZ = coefficientServiceZ;
        this.stockMax = stockMax;
        this.joursHistoriqueMin = joursHistoriqueMin;
        this.seuilDefautSansHistorique = seuilDefautSansHistorique;
        this.quantiteDefautSansHistorique = quantiteDefautSansHistorique;
    }

    /** Configuration par défaut prête à l'emploi. */
    public static ParametresPolitique parDefaut() {
        return new ParametresPolitique(1.65, null, 7, 5, 10);
    }

    public double getCoefficientServiceZ() { return coefficientServiceZ; }
    public Integer getStockMax() { return stockMax; }
    public int getJoursHistoriqueMin() { return joursHistoriqueMin; }
    public int getSeuilDefautSansHistorique() { return seuilDefautSansHistorique; }
    public int getQuantiteDefautSansHistorique() { return quantiteDefautSansHistorique; }
}
