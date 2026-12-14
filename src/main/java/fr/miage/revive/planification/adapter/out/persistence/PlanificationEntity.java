package fr.miage.revive.planification.adapter.out.persistence;

import fr.miage.revive.planification.domain.model.CollecteNonPlanifiee;
import fr.miage.revive.planification.domain.model.MethodePlanification;
import fr.miage.revive.planification.domain.model.Passage;
import fr.miage.revive.planification.domain.model.Planification;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import fr.miage.revive.planification.domain.model.StatutPlanification;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

/** En-tête d'un planning ; ses passages et ses collectes non planifiées sont dans leurs propres tables. */
@Entity
@Table(name = "planification")
public class PlanificationEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "jour", nullable = false)
    LocalDate jour;
    @Column(name = "date_calcul", nullable = false)
    LocalDateTime dateCalcul;
    @Column(name = "statut", nullable = false)
    String statut;
    @Column(name = "methode", nullable = false)
    String methode;
    @Column(name = "duree_calcul_ms", nullable = false)
    Long dureeCalculMs;
    @Column(name = "complete", nullable = false)
    Boolean complete;
    @Column(name = "trajet_total_min", nullable = false)
    Integer trajetTotalMin;
    @Column(name = "noeuds_explores", nullable = false)
    Long noeudsExplores;

    protected PlanificationEntity() {
        // requis par JPA
    }

    static PlanificationEntity depuis(Planification planning) {
        PlanificationEntity e = new PlanificationEntity();
        e.id = planning.id();
        e.jour = planning.jour();
        e.dateCalcul = planning.dateCalcul();
        e.statut = planning.statut().name();
        e.methode = planning.methode().name();
        e.dureeCalculMs = planning.dureeCalculMs();
        e.complete = planning.resultat().complete();
        e.trajetTotalMin = planning.resultat().trajetTotalMin();
        e.noeudsExplores = planning.resultat().noeudsExplores();
        return e;
    }

    Planification versDomaine(List<Passage> passages, List<CollecteNonPlanifiee> nonPlanifiees) {
        return new Planification(id, jour, dateCalcul, StatutPlanification.valueOf(statut),
                MethodePlanification.valueOf(methode), dureeCalculMs,
                new ResultatPlanification(passages, nonPlanifiees, trajetTotalMin, complete, noeudsExplores));
    }
}
