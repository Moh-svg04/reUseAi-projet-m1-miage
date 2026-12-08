package fr.miage.revive.optimisationtournee.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

/**
 * Les trajets entre tous les points d'une tournée, calculés UNE seule fois puis réutilisés par les deux
 * méthodes (décision 3). Le point 0 est le dépôt ; les points 1 à n sont les collectes, dans l'ordre saisi.
 * Les distances par la route peuvent être différentes à l'aller et au retour (sens uniques) : la matrice
 * n'est pas forcément symétrique.
 */
public final class MatriceTrajets {

    /** Vitesse supposée pour un trajet estimé à vol d'oiseau (décision 6 de la fiche). */
    public static final double VITESSE_VOL_OISEAU_KMH = 20.0;

    private final Trajet[][] trajets;

    public MatriceTrajets(Trajet[][] trajets) {
        obligatoire(trajets, "les trajets");
        int n = trajets.length;
        exiger(n >= 1, "il faut au moins le dépôt");
        this.trajets = new Trajet[n][];
        for (int i = 0; i < n; i++) {
            exiger(trajets[i] != null && trajets[i].length == n, "la matrice des trajets doit être carrée");
            this.trajets[i] = trajets[i].clone();
            for (int j = 0; j < n; j++) {
                exiger(i == j || this.trajets[i][j] != null, "il manque le trajet " + i + " → " + j);
            }
        }
    }

    /** Pratique pour les tests : des kilomètres seulement, durées à 20 km/h, aucun trajet à vol d'oiseau. */
    public static MatriceTrajets depuisKm(double[][] km) {
        Trajet[][] trajets = new Trajet[km.length][km.length];
        for (int i = 0; i < km.length; i++) {
            for (int j = 0; j < km.length; j++) {
                trajets[i][j] = new Trajet(km[i][j], km[i][j] / VITESSE_VOL_OISEAU_KMH * 60, false);
            }
        }
        return new MatriceTrajets(trajets);
    }

    /** Nombre de points, dépôt compris. */
    public int taille() {
        return trajets.length;
    }

    /** Nombre de collectes (points 1 à n). */
    public int nombreCollectes() {
        return trajets.length - 1;
    }

    public double km(int depuis, int vers) {
        return depuis == vers ? 0 : trajets[depuis][vers].km();
    }

    public double minutes(int depuis, int vers) {
        return depuis == vers ? 0 : trajets[depuis][vers].minutes();
    }

    public boolean estVolOiseau(int depuis, int vers) {
        return depuis != vers && trajets[depuis][vers].volOiseau();
    }

    public int nombreTrajets() {
        return taille() * (taille() - 1);
    }

    public int nombreTrajetsVolOiseau() {
        int nombre = 0;
        for (int i = 0; i < taille(); i++) {
            for (int j = 0; j < taille(); j++) {
                if (estVolOiseau(i, j)) {
                    nombre++;
                }
            }
        }
        return nombre;
    }

    public Mesure mesure() {
        int volOiseau = nombreTrajetsVolOiseau();
        if (volOiseau == 0) {
            return Mesure.ROUTE;
        }
        return volOiseau == nombreTrajets() ? Mesure.VOL_OISEAU : Mesure.MIXTE;
    }
}
