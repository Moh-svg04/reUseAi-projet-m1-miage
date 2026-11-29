package fr.miage.revive.api;

import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ProblemDetail;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

/**
 * Traduit les exceptions métier en réponses RFC 9457 (application/problem+json), pour toute l'API.
 * Les features peuvent lever ces mêmes exceptions (ou des sous-classes) : elles seront traduites ici.
 * Les erreurs de validation des DTO (@Valid) sont déjà gérées par Spring (spring.mvc.problemdetails.enabled).
 */
@RestControllerAdvice
public class GestionnaireErreurs {

    @ExceptionHandler(RessourceIntrouvableException.class)
    ProblemDetail introuvable(RessourceIntrouvableException e) {
        return probleme(HttpStatus.NOT_FOUND, "Ressource introuvable", e.getMessage());
    }

    @ExceptionHandler(DonneeInvalideException.class)
    ProblemDetail invalide(DonneeInvalideException e) {
        return probleme(HttpStatus.BAD_REQUEST, "Donnée invalide", e.getMessage());
    }

    @ExceptionHandler(ConflitException.class)
    ProblemDetail conflit(ConflitException e) {
        return probleme(HttpStatus.CONFLICT, "Conflit", e.getMessage());
    }

    /** Dernier filet : une contrainte de la BD (unicité, clé étrangère, CHECK) a refusé l'écriture. */
    @ExceptionHandler(DataIntegrityViolationException.class)
    ProblemDetail integrite(DataIntegrityViolationException e) {
        return probleme(HttpStatus.CONFLICT, "Contrainte de la base de données", "L'opération viole une contrainte d'intégrité");
    }

    private static ProblemDetail probleme(HttpStatus statut, String titre, String detail) {
        ProblemDetail probleme = ProblemDetail.forStatusAndDetail(statut, detail);
        probleme.setTitle(titre);
        return probleme;
    }
}
