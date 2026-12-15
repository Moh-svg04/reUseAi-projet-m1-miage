package fr.miage.revive.chargement.application.port.out;

import fr.miage.revive.chargement.domain.model.PlanChargement;
import java.util.List;
import java.util.Optional;

public interface ChargementRepository {

    PlanChargement sauvegarder(PlanChargement plan);

    Optional<PlanChargement> trouver(Long id);

    List<PlanChargement> lister();
}
