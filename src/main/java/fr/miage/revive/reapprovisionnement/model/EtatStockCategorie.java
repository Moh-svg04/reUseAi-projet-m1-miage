package fr.miage.revive.reapprovisionnement.model;

public class EtatStockCategorie {
    private final String categorieId;
    private final String nomCategorie;
    private final int stockPhysique;
    private final int stockEnTransit;
    private final double demandeMoyenneJour;
    private final double ecartTypeDemande;
    private final double delaiCollecteJours;
    private final double ecartTypeDelai;
    private final int joursHistorique;
    private final double proportionJoursSansDemande;

    public EtatStockCategorie(
            String categorieId,
            String nomCategorie,
            int stockPhysique,
            int stockEnTransit,
            double demandeMoyenneJour,
            double ecartTypeDemande,
            double delaiCollecteJours,
            double ecartTypeDelai,
            int joursHistorique,
            double proportionJoursSansDemande) {
        this.categorieId = categorieId;
        this.nomCategorie = nomCategorie;
        this.stockPhysique = stockPhysique;
        this.stockEnTransit = stockEnTransit;
        this.demandeMoyenneJour = demandeMoyenneJour;
        this.ecartTypeDemande = ecartTypeDemande;
        this.delaiCollecteJours = delaiCollecteJours;
        this.ecartTypeDelai = ecartTypeDelai;
        this.joursHistorique = joursHistorique;
        this.proportionJoursSansDemande = proportionJoursSansDemande;
    }

    public String getCategorieId() { return categorieId; }
    public String getNomCategorie() { return nomCategorie; }
    public int getStockPhysique() { return stockPhysique; }
    public int getStockEnTransit() { return stockEnTransit; }
    public double getDemandeMoyenneJour() { return demandeMoyenneJour; }
    public double getEcartTypeDemande() { return ecartTypeDemande; }
    public double getDelaiCollecteJours() { return delaiCollecteJours; }
    public double getEcartTypeDelai() { return ecartTypeDelai; }
    public int getJoursHistorique() { return joursHistorique; }
    public double getProportionJoursSansDemande() { return proportionJoursSansDemande; }
}
