package fr.miage.revive.optimisationtournee.application.port.out;

import fr.miage.revive.optimisationtournee.domain.model.Trajet;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.Optional;

/**
 * Trajets par la route. Implémenté en passant par le port d'entrée de F04 (CalculerItineraire) :
 * F06 ne dépend ainsi ni des classes de F04 dans son domaine, ni de la carte pour ses tests.
 */
public interface TrajetsRoutiers {

    /** La carte routière de F04 est-elle chargée ? */
    boolean carteChargee();

    /** Trajet routier le plus court en distance ; vide si la route ne relie pas les deux positions. */
    Optional<Trajet> entre(Coordonnees depart, Coordonnees arrivee);
}
