package fr.miage.revive.planification.adapter.out.persistence;

import org.springframework.data.jpa.repository.JpaRepository;

public interface PlanificationJpaRepository extends JpaRepository<PlanificationEntity, Long> {
}
