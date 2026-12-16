package fr.miage.revive.affectationequipes.adapter.out.itineraire;

import fr.miage.revive.affectationequipes.application.port.out.DistancesRoutieres;
import fr.miage.revive.itineraire.application.port.in.CalculerItineraire;
import fr.miage.revive.itineraire.domain.algo.Algorithme;
import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.Lieu;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.OptionalDouble;
import org.springframework.stereotype.Component;

/**
 * Distances routières de F07, calculées par F04 en passant UNIQUEMENT par son port d'entrée (comme F06).
 * A* donne la même distance que Dijkstra, en explorant moins de carrefours.
 * Un trajet impossible pour F04 donne un résultat vide : le service l'estime alors à vol d'oiseau.
 */
@Component
class DistancesRoutieresParF04 implements DistancesRoutieres {

    private final CalculerItineraire itineraires;

    DistancesRoutieresParF04(CalculerItineraire itineraires) {
        this.itineraires = itineraires;
    }

    @Override
    public OptionalDouble distanceKm(Coordonnees depart, Coordonnees arrivee) {
        try {
            return OptionalDouble.of(itineraires.entre(lieu("F07-DEPOT", depart), lieu("F07-COLLECTE", arrivee),
                    Critere.DISTANCE, Algorithme.A_ETOILE).distanceM() / 1000.0);
        } catch (RessourceIntrouvableException | DonneeInvalideException | ConflitException routeImpossible) {
            return OptionalDouble.empty();
        }
    }

    private static Lieu lieu(String reference, Coordonnees position) {
        return new Lieu(reference, "Point F07", Lieu.TypeLieu.COLLECTE, position);
    }
}
