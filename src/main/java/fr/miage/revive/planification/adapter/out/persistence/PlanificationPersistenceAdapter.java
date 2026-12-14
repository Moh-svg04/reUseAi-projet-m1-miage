package fr.miage.revive.planification.adapter.out.persistence;

import fr.miage.revive.planification.application.port.out.PlanificationRepository;
import fr.miage.revive.planification.domain.model.CollecteNonPlanifiee;
import fr.miage.revive.planification.domain.model.Passage;
import fr.miage.revive.planification.domain.model.Planification;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

/** Un planning est stocké sur trois tables : planification (en-tête), passage_planifie et collecte_non_planifiee. */
@Component
class PlanificationPersistenceAdapter implements PlanificationRepository {

    private final PlanificationJpaRepository plannings;
    private final PassagePlanifieJpaRepository passages;
    private final CollecteNonPlanifieeJpaRepository nonPlanifiees;

    PlanificationPersistenceAdapter(PlanificationJpaRepository plannings, PassagePlanifieJpaRepository passages,
            CollecteNonPlanifieeJpaRepository nonPlanifiees) {
        this.plannings = plannings;
        this.passages = passages;
        this.nonPlanifiees = nonPlanifiees;
    }

    /** Enregistre l'en-tête puis remplace les lignes du planning (simple et sûr : un planning a peu de lignes). */
    @Override
    @Transactional
    public Planification enregistrer(Planification planning) {
        PlanificationEntity entete = plannings.save(PlanificationEntity.depuis(planning));
        passages.deleteByPlanificationId(entete.id);
        nonPlanifiees.deleteByPlanificationId(entete.id);
        passages.flush();
        nonPlanifiees.flush();
        passages.saveAll(planning.resultat().passages().stream()
                .map(p -> new PassagePlanifieEntity(entete.id, p)).toList());
        nonPlanifiees.saveAll(planning.resultat().nonPlanifiees().stream()
                .map(n -> new CollecteNonPlanifieeEntity(entete.id, n)).toList());
        return entete.versDomaine(planning.resultat().passages(), planning.resultat().nonPlanifiees());
    }

    @Override
    @Transactional(readOnly = true)
    public List<Planification> lister() {
        return plannings.findAll(Sort.by("id")).stream().map(this::versDomaine).toList();
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Planification> trouver(Long id) {
        return plannings.findById(id).map(this::versDomaine);
    }

    private Planification versDomaine(PlanificationEntity entete) {
        List<Passage> lignes = passages.findByPlanificationIdOrderById(entete.id).stream()
                .map(PassagePlanifieEntity::versDomaine).toList();
        List<CollecteNonPlanifiee> restes = nonPlanifiees.findByPlanificationIdOrderById(entete.id).stream()
                .map(CollecteNonPlanifieeEntity::versDomaine).toList();
        return entete.versDomaine(lignes, restes);
    }
}
