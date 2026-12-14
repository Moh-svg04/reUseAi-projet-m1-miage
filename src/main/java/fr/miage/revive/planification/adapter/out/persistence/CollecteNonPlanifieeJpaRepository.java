package fr.miage.revive.planification.adapter.out.persistence;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CollecteNonPlanifieeJpaRepository extends JpaRepository<CollecteNonPlanifieeEntity, Long> {

    List<CollecteNonPlanifieeEntity> findByPlanificationIdOrderById(Long planificationId);

    void deleteByPlanificationId(Long planificationId);
}
