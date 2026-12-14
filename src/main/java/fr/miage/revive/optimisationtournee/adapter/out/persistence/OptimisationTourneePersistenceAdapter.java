package fr.miage.revive.optimisationtournee.adapter.out.persistence;

import fr.miage.revive.optimisationtournee.application.port.out.OptimisationTourneeRepository;
import fr.miage.revive.optimisationtournee.domain.model.OptimisationTournee;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;

@Component
class OptimisationTourneePersistenceAdapter implements OptimisationTourneeRepository {

    private final OptimisationTourneeJpaRepository optimisations;

    OptimisationTourneePersistenceAdapter(OptimisationTourneeJpaRepository optimisations) {
        this.optimisations = optimisations;
    }

    @Override
    public OptimisationTournee enregistrer(OptimisationTournee optimisation) {
        return optimisations.save(OptimisationTourneeEntity.depuis(optimisation)).versDomaine();
    }

    @Override
    public List<OptimisationTournee> lister() {
        return optimisations.findAll(Sort.by("id")).stream().map(OptimisationTourneeEntity::versDomaine).toList();
    }

    @Override
    public Optional<OptimisationTournee> trouver(Long id) {
        return optimisations.findById(id).map(OptimisationTourneeEntity::versDomaine);
    }
}
