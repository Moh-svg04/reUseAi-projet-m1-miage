package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.application.port.out.CampagneRepository;
import fr.miage.revive.socle.domain.model.Campagne;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;

@Component
class CampagnePersistenceAdapter implements CampagneRepository {

    private final CampagneJpaRepository jpa;

    CampagnePersistenceAdapter(CampagneJpaRepository jpa) {
        this.jpa = jpa;
    }

    @Override
    public List<Campagne> lister() {
        return jpa.findAll(Sort.by("id")).stream().map(CampagneEntity::versDomaine).toList();
    }

    @Override
    public Optional<Campagne> trouver(Long id) {
        return jpa.findById(id).map(CampagneEntity::versDomaine);
    }

    @Override
    public Campagne enregistrer(Campagne objet) {
        return jpa.save(CampagneEntity.depuis(objet)).versDomaine();
    }

    @Override
    public boolean referenceExiste(String reference) {
        return jpa.existsByReference(reference);
    }
}
