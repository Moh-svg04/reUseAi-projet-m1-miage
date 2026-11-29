package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.application.port.out.VehiculeRepository;
import fr.miage.revive.socle.domain.model.Vehicule;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;

@Component
class VehiculePersistenceAdapter implements VehiculeRepository {

    private final VehiculeJpaRepository jpa;

    VehiculePersistenceAdapter(VehiculeJpaRepository jpa) {
        this.jpa = jpa;
    }

    @Override
    public List<Vehicule> lister() {
        return jpa.findAll(Sort.by("id")).stream().map(VehiculeEntity::versDomaine).toList();
    }

    @Override
    public Optional<Vehicule> trouver(Long id) {
        return jpa.findById(id).map(VehiculeEntity::versDomaine);
    }

    @Override
    public Vehicule enregistrer(Vehicule objet) {
        return jpa.save(VehiculeEntity.depuis(objet)).versDomaine();
    }

    @Override
    public List<Vehicule> listerDisponibles() {
        return jpa.findByDisponibleTrueOrderById().stream().map(VehiculeEntity::versDomaine).toList();
    }

    @Override
    public boolean referenceExiste(String reference) {
        return jpa.existsByReference(reference);
    }

    @Override
    public boolean immatriculationExiste(String immatriculation) {
        return jpa.existsByImmatriculation(immatriculation);
    }
}
