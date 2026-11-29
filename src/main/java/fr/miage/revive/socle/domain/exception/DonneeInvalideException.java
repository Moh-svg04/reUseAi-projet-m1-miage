package fr.miage.revive.socle.domain.exception;

/** Une règle du domaine n'est pas respectée (invariant violé à la construction, statut inconnu…). Traduite en HTTP 400. */
public class DonneeInvalideException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    public DonneeInvalideException(String message) {
        super(message);
    }
}
