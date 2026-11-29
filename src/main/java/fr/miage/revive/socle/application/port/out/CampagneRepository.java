package fr.miage.revive.socle.application.port.out;

import fr.miage.revive.socle.domain.model.*;
import java.util.List;
import java.util.Optional;

/** Persistance des campagnes. Implémenté par l'adaptateur JPA. */
public interface CampagneRepository {

    List<Campagne> lister();

    Optional<Campagne> trouver(Long id);

    /** Crée (id null) ou met à jour, puis renvoie l'objet avec son id. */
    Campagne enregistrer(Campagne campagne);

    boolean referenceExiste(String reference);
}
