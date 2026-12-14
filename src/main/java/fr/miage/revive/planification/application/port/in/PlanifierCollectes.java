package fr.miage.revive.planification.application.port.in;

import fr.miage.revive.planification.domain.model.ComparaisonPlanification;
import fr.miage.revive.planification.domain.model.MethodePlanification;
import fr.miage.revive.planification.domain.model.Planification;
import fr.miage.revive.planification.domain.model.StatutPlanification;
import java.time.LocalDate;
import java.util.List;

/** Cas d'utilisation de F08 : proposer le planning d'un jour, le comparer à la méthode simple, puis le valider ou l'annuler. */
public interface PlanifierCollectes {

    /** Calcule et enregistre un planning au statut PROPOSE pour les collectes A_PLANIFIER du jour (rien n'est modifié dans le socle). */
    Planification planifier(LocalDate jour, MethodePlanification methode);

    /** Calcule le planning du jour avec les deux méthodes, sans rien enregistrer. */
    ComparaisonPlanification comparer(LocalDate jour);

    List<Planification> lister();

    Planification trouver(Long id);

    /**
     * VALIDE : une tournée d'origine « F08 » est créée par équipe utilisée, et les collectes placées passent PLANIFIEE.
     * ANNULE : rien ne change dans le socle.
     */
    Planification changerStatut(Long id, StatutPlanification statut);
}
