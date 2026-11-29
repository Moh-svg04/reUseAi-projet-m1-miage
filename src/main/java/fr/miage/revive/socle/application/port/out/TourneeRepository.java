package fr.miage.revive.socle.application.port.out;

import fr.miage.revive.socle.domain.model.*;
import java.util.List;
import java.util.Optional;

/** Persistance des tournées (avec leurs étapes ordonnées). Implémenté par l'adaptateur JPA. */
public interface TourneeRepository {

    List<Tournee> lister();

    Optional<Tournee> trouver(Long id);

    /** Crée (id null) ou met à jour, puis renvoie l'objet avec son id. */
    Tournee enregistrer(Tournee tournee);

    boolean referenceExiste(String reference);
}
