package fr.miage.revive.optimisationtournee.domain.algo;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;
import fr.miage.revive.optimisationtournee.domain.model.Trajet;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.List;
import java.util.Optional;
import java.util.function.BiFunction;

/**
 * Décision 2 de la fiche : chaque trajet est pris par la route si la carte est chargée et que la route le
 * trouve ; sinon, CE trajet seulement est estimé à vol d'oiseau (et marqué comme tel).
 */
public final class ConstructeurMatrice {

    private ConstructeurMatrice() {
    }

    /**
     * @param points        point 0 = dépôt, points 1 à n = collectes
     * @param routeChargee  la carte routière de F04 est-elle chargée ?
     * @param parLaRoute    trajet routier entre deux positions, vide si la route ne le trouve pas
     */
    public static MatriceTrajets construire(List<Coordonnees> points, boolean routeChargee,
            BiFunction<Coordonnees, Coordonnees, Optional<Trajet>> parLaRoute) {
        int n = points.size();
        Trajet[][] trajets = new Trajet[n][n];
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (i != j) {
                    Coordonnees depart = points.get(i);
                    Coordonnees arrivee = points.get(j);
                    Optional<Trajet> route = routeChargee ? parLaRoute.apply(depart, arrivee) : Optional.empty();
                    trajets[i][j] = route.orElseGet(() -> volOiseau(depart, arrivee));
                }
            }
        }
        return new MatriceTrajets(trajets);
    }

    static Trajet volOiseau(Coordonnees depart, Coordonnees arrivee) {
        double km = depart.distanceKm(arrivee);
        return new Trajet(km, km / MatriceTrajets.VITESSE_VOL_OISEAU_KMH * 60, true);
    }
}
