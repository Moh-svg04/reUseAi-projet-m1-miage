package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.application.port.out.CollecteRepository;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;

@Component
class CollectePersistenceAdapter implements CollecteRepository {

    private final CollecteJpaRepository jpa;

    CollectePersistenceAdapter(CollecteJpaRepository jpa) {
        this.jpa = jpa;
    }

    @Override
    public List<Collecte> lister() {
        return jpa.findAll(Sort.by("id")).stream().map(CollecteEntity::versDomaine).toList();
    }

    @Override
    public Optional<Collecte> trouver(Long id) {
        return jpa.findById(id).map(CollecteEntity::versDomaine);
    }

    @Override
    public Collecte enregistrer(Collecte objet) {
        return jpa.save(CollecteEntity.depuis(objet)).versDomaine();
    }

    @Override
    public List<Collecte> listerParStatut(StatutCollecte statut) {
        return jpa.findByStatutOrderById(statut.name()).stream().map(CollecteEntity::versDomaine).toList();
    }

    @Override
    public List<Collecte> listerParCampagne(Long campagneId) {
        return jpa.findByCampagneIdOrderById(campagneId).stream().map(CollecteEntity::versDomaine).toList();
    }

    @Override
    public boolean referenceExiste(String reference) {
        return jpa.existsByReference(reference);
    }
}
