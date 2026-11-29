package fr.miage.revive.socle.application.port.out;

import fr.miage.revive.socle.domain.model.*;
import java.util.List;
import java.util.Optional;

/** Persistance des lots d'objets. Implémenté par l'adaptateur JPA. */
public interface LotObjetRepository {

    List<LotObjet> lister();

    Optional<LotObjet> trouver(Long id);

    /** Crée (id null) ou met à jour, puis renvoie l'objet avec son id. */
    LotObjet enregistrer(LotObjet lot);

    List<LotObjet> listerParStatut(StatutLot statut);

    List<LotObjet> listerParCollecte(Long collecteId);

    boolean referenceExiste(String reference);
}
