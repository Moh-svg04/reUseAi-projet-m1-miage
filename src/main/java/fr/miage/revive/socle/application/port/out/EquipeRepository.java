package fr.miage.revive.socle.application.port.out;

import fr.miage.revive.socle.domain.model.*;
import java.util.List;
import java.util.Optional;

/** Persistance des équipes. Implémenté par l'adaptateur JPA. */
public interface EquipeRepository {

    List<Equipe> lister();

    Optional<Equipe> trouver(Long id);

    /** Crée (id null) ou met à jour, puis renvoie l'objet avec son id. */
    Equipe enregistrer(Equipe equipe);

    boolean referenceExiste(String reference);
}
