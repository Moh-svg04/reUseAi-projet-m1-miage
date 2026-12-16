package fr.miage.revive.affectationequipes.application.port.out;

import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.OptionalDouble;

/** Distance routière entre deux points, fournie par F04 ; vide si F04 ne sait pas la calculer. */
public interface DistancesRoutieres {

    OptionalDouble distanceKm(Coordonnees depart, Coordonnees arrivee);
}
