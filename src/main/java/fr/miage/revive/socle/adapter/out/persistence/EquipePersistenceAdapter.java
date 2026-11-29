package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.application.port.out.EquipeRepository;
import fr.miage.revive.socle.domain.model.Equipe;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;

@Component
class EquipePersistenceAdapter implements EquipeRepository {

    private final EquipeJpaRepository jpa;

    EquipePersistenceAdapter(EquipeJpaRepository jpa) {
        this.jpa = jpa;
    }

    @Override
    public List<Equipe> lister() {
        return jpa.findAll(Sort.by("id")).stream().map(EquipeEntity::versDomaine).toList();
    }

    @Override
    public Optional<Equipe> trouver(Long id) {
        return jpa.findById(id).map(EquipeEntity::versDomaine);
    }

    @Override
    public Equipe enregistrer(Equipe objet) {
        return jpa.save(EquipeEntity.depuis(objet)).versDomaine();
    }

    @Override
    public boolean referenceExiste(String reference) {
        return jpa.existsByReference(reference);
    }
}
