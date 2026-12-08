package fr.miage.revive.optimisationtournee.application.port.out;

import fr.miage.revive.optimisationtournee.domain.model.OptimisationTournee;
import java.util.List;
import java.util.Optional;

/** Historique des optimisations (table optimisation_tournee de V106). */
public interface OptimisationTourneeRepository {

    OptimisationTournee enregistrer(OptimisationTournee optimisation);

    List<OptimisationTournee> lister();

    Optional<OptimisationTournee> trouver(Long id);
}
