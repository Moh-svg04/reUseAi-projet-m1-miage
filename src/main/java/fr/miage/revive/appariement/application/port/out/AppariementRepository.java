package fr.miage.revive.appariement.application.port.out;

import fr.miage.revive.appariement.domain.model.Appariement;
import java.util.List;
import java.util.Optional;

/** Stockage des plans d'appariement (implémenté en JPA sur les tables de V102). */
public interface AppariementRepository {

    Appariement enregistrer(Appariement appariement);

    List<Appariement> lister();

    Optional<Appariement> trouver(Long id);
}
