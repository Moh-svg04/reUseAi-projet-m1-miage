package fr.miage.revive.appariement.adapter.out.persistence;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AffectationJpaRepository extends JpaRepository<AffectationEntity, Long> {

    List<AffectationEntity> findByAppariementIdOrderById(Long appariementId);

    void deleteByAppariementId(Long appariementId);
}
