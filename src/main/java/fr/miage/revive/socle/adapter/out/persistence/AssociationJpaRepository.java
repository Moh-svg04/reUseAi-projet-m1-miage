package fr.miage.revive.socle.adapter.out.persistence;

import org.springframework.data.jpa.repository.JpaRepository;

public interface AssociationJpaRepository extends JpaRepository<AssociationEntity, Long> {

    boolean existsByReference(String reference);
}
