package fr.miage.revive.optimisationtournee.adapter.out.itineraire;

import fr.miage.revive.itineraire.application.port.in.CalculerItineraire;
import fr.miage.revive.itineraire.domain.algo.Algorithme;
import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.Itineraire;
import fr.miage.revive.itineraire.domain.model.Lieu;
import fr.miage.revive.optimisationtournee.application.port.out.TrajetsRoutiers;
import fr.miage.revive.optimisationtournee.domain.model.Trajet;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.Optional;
import org.springframework.stereotype.Component;

/**
 * Trajets routiers de F06, calculés par F04 en passant UNIQUEMENT par son port d'entrée.
 * Un trajet que F04 ne sait pas calculer (aucun chemin, lieu trop loin du réseau, réseau non chargé)
 * donne un résultat vide : F06 l'estime alors à vol d'oiseau (décision 2 de la fiche).
 */
@Component
class TrajetsRoutiersParF04 implements TrajetsRoutiers {

    private static final double METRES_PAR_KM = 1000.0;
    private static final double SECONDES_PAR_MINUTE = 60.0;

    private final CalculerItineraire itineraires;

    TrajetsRoutiersParF04(CalculerItineraire itineraires) {
        this.itineraires = itineraires;
    }

    @Override
    public boolean carteChargee() {
        return itineraires.etatReseau().charge();
    }

    @Override
    public Optional<Trajet> entre(Coordonnees depart, Coordonnees arrivee) {
        try {
            Itineraire itineraire = itineraires.entre(lieu("F06-DEPART", depart), lieu("F06-ARRIVEE", arrivee),
                    Critere.DISTANCE, Algorithme.A_ETOILE);
            return Optional.of(new Trajet(itineraire.distanceM() / METRES_PAR_KM,
                    itineraire.dureeS() / SECONDES_PAR_MINUTE, false));
        } catch (RessourceIntrouvableException | DonneeInvalideException | ConflitException routeImpossible) {
            return Optional.empty();
        }
    }

    private static Lieu lieu(String reference, Coordonnees position) {
        return new Lieu(reference, "Point de tournée F06", Lieu.TypeLieu.COLLECTE, position);
    }
}
