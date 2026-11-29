package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.application.port.out.AssociationRepository;
import fr.miage.revive.socle.domain.model.Association;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;

@Component
class AssociationPersistenceAdapter implements AssociationRepository {

    private final AssociationJpaRepository jpa;

    AssociationPersistenceAdapter(AssociationJpaRepository jpa) {
        this.jpa = jpa;
    }

    @Override
    public List<Association> lister() {
        return jpa.findAll(Sort.by("id")).stream().map(AssociationEntity::versDomaine).toList();
    }

    @Override
    public Optional<Association> trouver(Long id) {
        return jpa.findById(id).map(AssociationEntity::versDomaine);
    }

    @Override
    public Association enregistrer(Association objet) {
        return jpa.save(AssociationEntity.depuis(objet)).versDomaine();
    }

    @Override
    public boolean referenceExiste(String reference) {
        return jpa.existsByReference(reference);
    }
}
