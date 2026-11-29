package fr.miage.revive.socle.adapter.out.persistence;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface LotObjetJpaRepository extends JpaRepository<LotObjetEntity, Long> {

    List<LotObjetEntity> findByStatutOrderById(String statut);

    List<LotObjetEntity> findByCollecteIdOrderById(Long collecteId);

    boolean existsByReference(String reference);
}
