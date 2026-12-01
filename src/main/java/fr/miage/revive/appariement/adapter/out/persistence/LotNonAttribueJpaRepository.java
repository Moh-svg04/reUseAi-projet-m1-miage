package fr.miage.revive.appariement.adapter.out.persistence;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface LotNonAttribueJpaRepository extends JpaRepository<LotNonAttribueEntity, Long> {

    List<LotNonAttribueEntity> findByAppariementIdOrderById(Long appariementId);

    void deleteByAppariementId(Long appariementId);
}
