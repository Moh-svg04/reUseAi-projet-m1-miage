package fr.miage.revive.itineraire.application.port.in;

import fr.miage.revive.itineraire.domain.algo.Algorithme;
import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.EtatReseau;
import fr.miage.revive.itineraire.domain.model.Itineraire;
import fr.miage.revive.itineraire.domain.model.Lieu;
import java.util.List;

/**
 * Cas d'utilisation F04 : calculer le plus court itinéraire routier entre deux lieux.
 * <p>
 * C'est aussi le point d'entrée des autres features qui ont besoin de distances routières (F06, F11, F15) :
 * elles injectent ce port et appellent {@link #entre(Lieu, Lieu, Critere, Algorithme)} avec leurs propres lieux.
 */
public interface CalculerItineraire {

    /** Au-delà de cette distance entre un lieu et le carrefour le plus proche, le lieu est hors de la zone couverte. */
    double DISTANCE_ACCES_MAX_M = 1000;

    /** Tous les lieux reliables (dépôts, collectes, associations), triés par type puis par référence. */
    List<Lieu> lieux();

    /**
     * @throws fr.miage.revive.socle.domain.exception.RessourceIntrouvableException référence inconnue (→ 404)
     * @throws fr.miage.revive.itineraire.domain.exception.ItineraireIntrouvableException aucun chemin (→ 404)
     * @throws fr.miage.revive.socle.domain.exception.DonneeInvalideException lieu trop loin du réseau (→ 400)
     * @throws fr.miage.revive.socle.domain.exception.ConflitException réseau routier non chargé (→ 409)
     */
    Itineraire entreLieux(String referenceDepart, String referenceArrivee, Critere critere, Algorithme algorithme);

    /** Même calcul pour deux lieux quelconques (par exemple construits par une autre feature). */
    Itineraire entre(Lieu depart, Lieu arrivee, Critere critere, Algorithme algorithme);

    EtatReseau etatReseau();
}
