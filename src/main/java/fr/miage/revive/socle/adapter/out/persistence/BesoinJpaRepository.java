package fr.miage.revive.socle.adapter.out.persistence;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface BesoinJpaRepository extends JpaRepository<BesoinEntity, Long> {

    List<BesoinEntity> findByStatutOrderById(String statut);

    List<BesoinEntity> findByAssociationIdOrderById(Long associationId);
}
