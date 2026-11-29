package fr.miage.revive.socle.adapter.out.persistence;

import org.springframework.data.jpa.repository.JpaRepository;

public interface TourneeJpaRepository extends JpaRepository<TourneeEntity, Long> {

    boolean existsByReference(String reference);
}
