package fr.miage.revive.chargement.adapter.out.persistence;

import org.springframework.data.jpa.repository.JpaRepository;

public interface PlanChargementJpaRepository
        extends JpaRepository<PlanChargementEntity, Long> {
}
