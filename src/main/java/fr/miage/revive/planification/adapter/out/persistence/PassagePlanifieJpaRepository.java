package fr.miage.revive.planification.adapter.out.persistence;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PassagePlanifieJpaRepository extends JpaRepository<PassagePlanifieEntity, Long> {

    List<PassagePlanifieEntity> findByPlanificationIdOrderById(Long planificationId);

    void deleteByPlanificationId(Long planificationId);
}
