package fr.miage.revive.socle.application.port.out;

import fr.miage.revive.socle.domain.model.*;
import java.util.List;
import java.util.Optional;

/** Persistance des collectes. Implémenté par l'adaptateur JPA. */
public interface CollecteRepository {

    List<Collecte> lister();

    Optional<Collecte> trouver(Long id);

    /** Crée (id null) ou met à jour, puis renvoie l'objet avec son id. */
    Collecte enregistrer(Collecte collecte);

    List<Collecte> listerParStatut(StatutCollecte statut);

    List<Collecte> listerParCampagne(Long campagneId);

    boolean referenceExiste(String reference);
}
