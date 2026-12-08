package fr.miage.revive.planification.adapter.out.persistence;

import fr.miage.revive.planification.domain.model.CollecteNonPlanifiee;
import fr.miage.revive.planification.domain.model.RaisonNonPlanification;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "collecte_non_planifiee")
public class CollecteNonPlanifieeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "planification_id", nullable = false)
    Long planificationId;
    @Column(name = "collecte_id", nullable = false)
    Long collecteId;
    @Column(name = "raison", nullable = false)
    String raison;

    protected CollecteNonPlanifieeEntity() {
        // requis par JPA
    }

    CollecteNonPlanifieeEntity(Long planificationId, CollecteNonPlanifiee nonPlanifiee) {
        this.planificationId = planificationId;
        this.collecteId = nonPlanifiee.collecteId();
        this.raison = nonPlanifiee.raison().name();
    }

    CollecteNonPlanifiee versDomaine() {
        return new CollecteNonPlanifiee(collecteId, RaisonNonPlanification.valueOf(raison));
    }
}
