package fr.miage.revive.itineraire.domain.exception;

import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;

/**
 * Aucun chemin n'existe entre les deux lieux sur le réseau routier (sens uniques, zone non reliée…).
 * Sous-classe de l'exception du socle : traduite en HTTP 404 (problem+json) par GestionnaireErreurs.
 */
public class ItineraireIntrouvableException extends RessourceIntrouvableException {

    private static final long serialVersionUID = 1L;

    public ItineraireIntrouvableException(String referenceDepart, String referenceArrivee) {
        super("Itinéraire", referenceDepart + " → " + referenceArrivee);
    }
}
