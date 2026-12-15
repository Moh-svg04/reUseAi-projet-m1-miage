package fr.miage.revive.optimisationtournee.domain.algo;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;

/**
 * Longueur et durée d'un circuit : départ du dépôt (point 0), passage par les collectes dans l'ordre donné,
 * retour au dépôt. Le dépôt n'apparaît pas dans {@code ordre} : il est implicite au début et à la fin.
 */
public final class LongueurCircuit {

    private static final int DEPOT = 0;

    private LongueurCircuit() {
    }

    public static double km(int[] ordre, MatriceTrajets m) {
        double total = 0;
        int precedent = DEPOT;
        for (int point : ordre) {
            total += m.km(precedent, point);
            precedent = point;
        }
        return total + m.km(precedent, DEPOT);
    }

    public static double minutes(int[] ordre, MatriceTrajets m) {
        double total = 0;
        int precedent = DEPOT;
        for (int point : ordre) {
            total += m.minutes(precedent, point);
            precedent = point;
        }
        return total + m.minutes(precedent, DEPOT);
    }
}
