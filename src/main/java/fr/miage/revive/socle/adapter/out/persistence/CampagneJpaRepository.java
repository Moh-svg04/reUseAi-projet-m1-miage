package fr.miage.revive.socle.adapter.out.persistence;

import org.springframework.data.jpa.repository.JpaRepository;

public interface CampagneJpaRepository extends JpaRepository<CampagneEntity, Long> {

    boolean existsByReference(String reference);
}
