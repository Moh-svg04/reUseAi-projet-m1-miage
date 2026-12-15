package fr.miage.revive.reapprovisionnement.model;

public class MetriquesEvaluation {
    private final String categorieId;
    private final int horizonJours;
    private final double tauxRuptureJours;         // Entre 0.0 et 1.0 (ex: 0.05 = 5 % de jours en rupture)
    private final double tauxDemandeNonSatisfaite; // Part des unités demandées non fournies
    private final double stockMoyen;               // Stock physique moyen sur la période
    private final int objetsInutilisesFinPeriode;  // Stock restant non écoulé à la fin de l'horizon
    private final double tauxObjetsInutilises;     // Ratio objets restants / volume total disponible
    private final int nombreCollectesDeclenchees;  // Nombre total d'ordres de collecte émis

    public MetriquesEvaluation(
            String categorieId,
            int horizonJours,
            double tauxRuptureJours,
            double tauxDemandeNonSatisfaite,
            double stockMoyen,
            int objetsInutilisesFinPeriode,
            double tauxObjetsInutilises,
            int nombreCollectesDeclenchees) {
        this.categorieId = categorieId;
        this.horizonJours = horizonJours;
        this.tauxRuptureJours = tauxRuptureJours;
        this.tauxDemandeNonSatisfaite = tauxDemandeNonSatisfaite;
        this.stockMoyen = stockMoyen;
        this.objetsInutilisesFinPeriode = objetsInutilisesFinPeriode;
        this.tauxObjetsInutilises = tauxObjetsInutilises;
        this.nombreCollectesDeclenchees = nombreCollectesDeclenchees;
    }

    public String getCategorieId() { return categorieId; }
    public int getHorizonJours() { return horizonJours; }
    public double getTauxRuptureJours() { return tauxRuptureJours; }
    public double getTauxDemandeNonSatisfaite() { return tauxDemandeNonSatisfaite; }
    public double getStockMoyen() { return stockMoyen; }
    public int getObjetsInutilisesFinPeriode() { return objetsInutilisesFinPeriode; }
    public double getTauxObjetsInutilises() { return tauxObjetsInutilises; }
    public int getNombreCollectesDeclenchees() { return nombreCollectesDeclenchees; }
}