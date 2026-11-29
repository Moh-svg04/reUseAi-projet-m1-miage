package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.application.port.out.LotObjetRepository;
import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutLot;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;

@Component
class LotObjetPersistenceAdapter implements LotObjetRepository {

    private final LotObjetJpaRepository jpa;

    LotObjetPersistenceAdapter(LotObjetJpaRepository jpa) {
        this.jpa = jpa;
    }

    @Override
    public List<LotObjet> lister() {
        return jpa.findAll(Sort.by("id")).stream().map(LotObjetEntity::versDomaine).toList();
    }

    @Override
    public Optional<LotObjet> trouver(Long id) {
        return jpa.findById(id).map(LotObjetEntity::versDomaine);
    }

    @Override
    public LotObjet enregistrer(LotObjet objet) {
        return jpa.save(LotObjetEntity.depuis(objet)).versDomaine();
    }

    @Override
    public List<LotObjet> listerParStatut(StatutLot statut) {
        return jpa.findByStatutOrderById(statut.name()).stream().map(LotObjetEntity::versDomaine).toList();
    }

    @Override
    public List<LotObjet> listerParCollecte(Long collecteId) {
        return jpa.findByCollecteIdOrderById(collecteId).stream().map(LotObjetEntity::versDomaine).toList();
    }

    @Override
    public boolean referenceExiste(String reference) {
        return jpa.existsByReference(reference);
    }
}
