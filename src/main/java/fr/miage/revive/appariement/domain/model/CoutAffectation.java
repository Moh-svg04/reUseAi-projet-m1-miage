package fr.miage.revive.appariement.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

/**
 * Coût d'attribuer un lot à un besoin, avec son détail (pour expliquer le choix à l'écran).
 * Chaque critère est ramené entre 0 (idéal) et 1 (pire) ; le coût total est leur somme pondérée
 * (poids choisis dans la fiche F02), donc lui aussi entre 0 et 1.
 */
public record CoutAffectation(double criterePriorite, double critereDistance, double critereDelai, double distanceKm) {

    public static final double POIDS_PRIORITE = 0.5;
    public static final double POIDS_DISTANCE = 0.3;
    public static final double POIDS_DELAI = 0.2;

    public CoutAffectation {
        exigerEntreZeroEtUn(criterePriorite, "le critère de priorité");
        exigerEntreZeroEtUn(critereDistance, "le critère de distance");
        exigerEntreZeroEtUn(critereDelai, "le critère de délai");
        exiger(distanceKm >= 0, "la distance ne peut pas être négative");
    }

    public double total() {
        double somme = POIDS_PRIORITE * criterePriorite + POIDS_DISTANCE * critereDistance + POIDS_DELAI * critereDelai;
        // Les poids font 1 : le min ne corrige qu'un éventuel arrondi flottant (1.0000000000000002).
        return Math.min(somme, 1.0);
    }

    private static void exigerEntreZeroEtUn(double valeur, String nom) {
        exiger(valeur >= 0 && valeur <= 1, nom + " doit être compris entre 0 et 1");
    }
}
