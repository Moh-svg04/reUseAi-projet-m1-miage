package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.application.port.out.BesoinRepository;
import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;

@Component
class BesoinPersistenceAdapter implements BesoinRepository {

    private final BesoinJpaRepository jpa;

    BesoinPersistenceAdapter(BesoinJpaRepository jpa) {
        this.jpa = jpa;
    }

    @Override
    public List<Besoin> lister() {
        return jpa.findAll(Sort.by("id")).stream().map(BesoinEntity::versDomaine).toList();
    }

    @Override
    public Optional<Besoin> trouver(Long id) {
        return jpa.findById(id).map(BesoinEntity::versDomaine);
    }

    @Override
    public Besoin enregistrer(Besoin objet) {
        return jpa.save(BesoinEntity.depuis(objet)).versDomaine();
    }

    @Override
    public List<Besoin> listerParStatut(StatutBesoin statut) {
        return jpa.findByStatutOrderById(statut.name()).stream().map(BesoinEntity::versDomaine).toList();
    }

    @Override
    public List<Besoin> listerParAssociation(Long associationId) {
        return jpa.findByAssociationIdOrderById(associationId).stream().map(BesoinEntity::versDomaine).toList();
    }
}
