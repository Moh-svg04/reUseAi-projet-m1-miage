package fr.miage.revive.socle.application.port.out;

import fr.miage.revive.socle.domain.model.*;
import java.util.List;
import java.util.Optional;

/** Persistance des associations. Implémenté par l'adaptateur JPA. */
public interface AssociationRepository {

    List<Association> lister();

    Optional<Association> trouver(Long id);

    /** Crée (id null) ou met à jour, puis renvoie l'objet avec son id. */
    Association enregistrer(Association association);

    boolean referenceExiste(String reference);
}
