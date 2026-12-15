package fr.miage.revive.planification.application.port.out;

import fr.miage.revive.planification.domain.model.Planification;
import java.util.List;
import java.util.Optional;

/** Stockage des plannings (implémenté en JPA sur les tables de V108). */
public interface PlanificationRepository {

    Planification enregistrer(Planification planification);

    List<Planification> lister();

    Optional<Planification> trouver(Long id);
}
