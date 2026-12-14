package fr.miage.revive.planification.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.socle.domain.exception.ConflitException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Planning d'un jour : le résultat d'un calcul, que le responsable valide ou annule.
 * Invariant : chaque collecte apparaît une seule fois, soit placée (passage), soit non planifiée.
 */
public record Planification(Long id, LocalDate jour, LocalDateTime dateCalcul, StatutPlanification statut,
        MethodePlanification methode, long dureeCalculMs, ResultatPlanification resultat) {

    public Planification {
        obligatoire(jour, "le jour");
        obligatoire(dateCalcul, "la date de calcul");
        obligatoire(statut, "le statut");
        obligatoire(methode, "la méthode");
        obligatoire(resultat, "le résultat");
        exiger(dureeCalculMs >= 0, "la durée de calcul ne peut pas être négative");
        verifierUneFoisChacune(resultat);
    }

    /** Nouveau planning issu d'un calcul : toujours au statut PROPOSE. */
    public static Planification propose(LocalDate jour, LocalDateTime dateCalcul, MethodePlanification methode,
            long dureeCalculMs, ResultatPlanification resultat) {
        return new Planification(null, jour, dateCalcul, StatutPlanification.PROPOSE, methode, dureeCalculMs, resultat);
    }

    /**
     * Un planning ne change de statut qu'une fois : de PROPOSE vers VALIDE ou ANNULE.
     * @throws ConflitException si le planning a déjà été validé ou annulé (HTTP 409)
     */
    public Planification avecStatut(StatutPlanification nouveauStatut) {
        obligatoire(nouveauStatut, "le statut");
        exiger(nouveauStatut != StatutPlanification.PROPOSE, "un planning ne peut passer qu'à VALIDE ou ANNULE");
        if (statut != StatutPlanification.PROPOSE) {
            throw new ConflitException("le planning " + id + " est déjà " + statut);
        }
        return new Planification(id, jour, dateCalcul, nouveauStatut, methode, dureeCalculMs, resultat);
    }

    private static void verifierUneFoisChacune(ResultatPlanification resultat) {
        Set<Long> vues = new HashSet<>();
        for (Passage passage : resultat.passages()) {
            exiger(vues.add(passage.collecteId()), "la collecte " + passage.collecteId() + " est placée deux fois");
        }
        for (CollecteNonPlanifiee nonPlanifiee : resultat.nonPlanifiees()) {
            exiger(vues.add(nonPlanifiee.collecteId()),
                    "la collecte " + nonPlanifiee.collecteId() + " apparaît deux fois dans le planning");
        }
    }
}
