package fr.miage.revive.prevision.domain.exception;

/** Le système linéaire n'a pas de solution unique (un pivot est nul ou quasi nul). */
public class SystemeSingulierException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    public SystemeSingulierException(String message) {
        super(message);
    }
}
