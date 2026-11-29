package fr.miage.revive.socle.application.port.out;

import fr.miage.revive.socle.domain.model.*;
import java.util.List;
import java.util.Optional;

/** Persistance des besoins des associations. Implémenté par l'adaptateur JPA. */
public interface BesoinRepository {

    List<Besoin> lister();

    Optional<Besoin> trouver(Long id);

    /** Crée (id null) ou met à jour, puis renvoie l'objet avec son id. */
    Besoin enregistrer(Besoin besoin);

    List<Besoin> listerParStatut(StatutBesoin statut);

    List<Besoin> listerParAssociation(Long associationId);
}
