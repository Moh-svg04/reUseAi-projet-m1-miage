package fr.miage.revive.socle.adapter.out.persistence;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface VehiculeJpaRepository extends JpaRepository<VehiculeEntity, Long> {

    List<VehiculeEntity> findByDisponibleTrueOrderById();

    boolean existsByReference(String reference);

    boolean existsByImmatriculation(String immatriculation);
}
