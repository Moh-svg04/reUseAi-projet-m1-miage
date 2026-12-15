package fr.miage.revive.appariement.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.socle.domain.exception.ConflitException;
import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Plan d'appariement : le résultat d'un calcul, que le responsable valide ou annule.
 * Invariants : dans un plan, un lot apparaît au plus une fois (affecté OU non attribué)
 * et un besoin reçoit au plus un lot.
 */
public record Appariement(Long id, LocalDateTime dateCalcul, StatutAppariement statut,
        List<Affectation> affectations, List<Long> lotsNonAttribues) {

    public Appariement {
        obligatoire(dateCalcul, "la date de calcul");
        obligatoire(statut, "le statut");
        affectations = List.copyOf(obligatoire(affectations, "les affectations"));
        lotsNonAttribues = List.copyOf(obligatoire(lotsNonAttribues, "les lots non attribués"));
        verifierUnPourUn(affectations, lotsNonAttribues);
    }

    /** Nouveau plan issu d'un calcul : toujours au statut PROPOSE. */
    public static Appariement propose(LocalDateTime dateCalcul, List<Affectation> affectations, List<Long> lotsNonAttribues) {
        return new Appariement(null, dateCalcul, StatutAppariement.PROPOSE, affectations, lotsNonAttribues);
    }

    public double coutTotal() {
        return affectations.stream().mapToDouble(a -> a.cout().total()).sum();
    }

    /**
     * Un plan ne change de statut qu'une fois : de PROPOSE vers VALIDE ou ANNULE.
     * @throws ConflitException si le plan a déjà été validé ou annulé (HTTP 409)
     */
    public Appariement avecStatut(StatutAppariement nouveauStatut) {
        obligatoire(nouveauStatut, "le statut");
        exiger(nouveauStatut != StatutAppariement.PROPOSE, "un plan ne peut passer qu'à VALIDE ou ANNULE");
        if (statut != StatutAppariement.PROPOSE) {
            throw new ConflitException("le plan d'appariement " + id + " est déjà " + statut);
        }
        return new Appariement(id, dateCalcul, nouveauStatut, affectations, lotsNonAttribues);
    }

    private static void verifierUnPourUn(List<Affectation> affectations, List<Long> lotsNonAttribues) {
        Set<Long> lotsVus = new HashSet<>();
        Set<Long> besoinsVus = new HashSet<>();
        for (Affectation affectation : affectations) {
            exiger(lotsVus.add(affectation.lotId()), "le lot " + affectation.lotId() + " est affecté deux fois");
            exiger(besoinsVus.add(affectation.besoinId()), "le besoin " + affectation.besoinId() + " reçoit deux lots");
        }
        for (Long lotId : lotsNonAttribues) {
            exiger(lotsVus.add(lotId), "le lot " + lotId + " apparaît deux fois dans le plan");
        }
    }
}
