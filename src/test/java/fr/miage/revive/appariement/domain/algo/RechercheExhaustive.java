package fr.miage.revive.appariement.domain.algo;

/**
 * Solution « naïve » de référence pour les tests : essaie les n! affectations et garde la moins chère.
 * Toujours juste, mais impraticable au-delà d'une dizaine de lignes (c'est l'alternative écartée de la fiche).
 */
final class RechercheExhaustive implements AlgorithmeAffectation {

    private double[][] couts;
    private int[] meilleure;
    private double meilleurCout;

    @Override
    public int[] resoudre(double[][] couts) {
        int n = couts.length;
        this.couts = couts;
        this.meilleure = new int[n];
        this.meilleurCout = Double.POSITIVE_INFINITY;
        essayer(0, new int[n], new boolean[n], 0.0);
        return meilleure.clone();
    }

    /** Place la ligne {@code ligne} sur chaque colonne encore libre, puis passe à la suivante. */
    private void essayer(int ligne, int[] enCours, boolean[] colonnePrise, double coutPartiel) {
        if (ligne == couts.length) {
            if (coutPartiel < meilleurCout) {
                meilleurCout = coutPartiel;
                meilleure = enCours.clone();
            }
            return;
        }
        for (int colonne = 0; colonne < couts.length; colonne++) {
            if (!colonnePrise[colonne]) {
                colonnePrise[colonne] = true;
                enCours[ligne] = colonne;
                essayer(ligne + 1, enCours, colonnePrise, coutPartiel + couts[ligne][colonne]);
                colonnePrise[colonne] = false;
            }
        }
    }
}
