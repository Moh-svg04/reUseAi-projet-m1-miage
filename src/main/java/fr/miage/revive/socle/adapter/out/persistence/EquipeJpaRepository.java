package fr.miage.revive.socle.adapter.out.persistence;

import org.springframework.data.jpa.repository.JpaRepository;

public interface EquipeJpaRepository extends JpaRepository<EquipeEntity, Long> {

    boolean existsByReference(String reference);
}
