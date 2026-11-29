package fr.miage.revive.socle.adapter.out.persistence;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface EtapeTourneeJpaRepository extends JpaRepository<EtapeTourneeEntity, Long> {

    List<EtapeTourneeEntity> findByTourneeIdOrderByOrdre(Long tourneeId);

    void deleteByTourneeId(Long tourneeId);
}
