package fr.miage.revive.socle.domain.exception;

/** La ressource demandée n'existe pas. Traduite en HTTP 404. */
public class RessourceIntrouvableException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    public RessourceIntrouvableException(String typeRessource, Object identifiant) {
        super(typeRessource + " introuvable : " + identifiant);
    }
}
