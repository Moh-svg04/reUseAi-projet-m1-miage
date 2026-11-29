package fr.miage.revive.socle.adapter.out.persistence;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CollecteJpaRepository extends JpaRepository<CollecteEntity, Long> {

    List<CollecteEntity> findByStatutOrderById(String statut);

    List<CollecteEntity> findByCampagneIdOrderById(Long campagneId);

    boolean existsByReference(String reference);
}
