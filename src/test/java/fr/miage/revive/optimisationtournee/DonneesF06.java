package fr.miage.revive.optimisationtournee;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;
import java.util.Random;

/** Jeux de données des tests de F06 : des points sur un plan (en km) ou des trajets aléatoires à sens uniques. */
public final class DonneesF06 {

    private DonneesF06() {
    }

    /**
     * Le carré de 4 km de la fiche : D (dépôt) en bas à gauche, A en haut à gauche, B en haut à droite,
     * C en bas à droite. Points : 0 = D, 1 = A, 2 = B, 3 = C.
     */
    public static MatriceTrajets carreDeLaFiche() {
        return plan(new double[][] {{0, 0}, {0, 4}, {4, 4}, {4, 0}});
    }

    /** Distances à vol d'oiseau entre des points d'un plan, donnés en km : {x, y}. Le point 0 est le dépôt. */
    public static MatriceTrajets plan(double[][] points) {
        int n = points.length;
        double[][] km = new double[n][n];
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                km[i][j] = Math.hypot(points[i][0] - points[j][0], points[i][1] - points[j][1]);
            }
        }
        return MatriceTrajets.depuisKm(km);
    }

    /** {@code n} collectes (plus le dépôt) placées au hasard dans un carré de 20 km. */
    public static MatriceTrajets planAleatoire(Random hasard, int n) {
        double[][] points = new double[n + 1][2];
        for (double[] point : points) {
            point[0] = hasard.nextDouble() * 20;
            point[1] = hasard.nextDouble() * 20;
        }
        return plan(points);
    }

    /** Trajets par la route avec des sens uniques : l'aller et le retour n'ont pas la même longueur. */
    public static MatriceTrajets sensUniquesAleatoire(Random hasard, int n) {
        double[][] km = new double[n + 1][n + 1];
        for (int i = 0; i <= n; i++) {
            for (int j = 0; j <= n; j++) {
                km[i][j] = i == j ? 0 : 1 + hasard.nextDouble() * 15;
            }
        }
        return MatriceTrajets.depuisKm(km);
    }
}
