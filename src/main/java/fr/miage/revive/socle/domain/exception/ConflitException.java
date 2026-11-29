package fr.miage.revive.socle.domain.exception;

/** L'opération entre en conflit avec l'état existant (référence déjà utilisée…). Traduite en HTTP 409. */
public class ConflitException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    public ConflitException(String message) {
        super(message);
    }
}
