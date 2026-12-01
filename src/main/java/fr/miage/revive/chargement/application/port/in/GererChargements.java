package fr.miage.revive.chargement.application.port.in;

import fr.miage.revive.chargement.domain.model.PlanChargement;
import java.util.List;

public interface GererChargements {

    PlanChargement generer(
        List<Long> lotIds,
        List<Long> vehiculeIds);

    PlanChargement trouver(Long id);

    List<PlanChargement> lister();
}
