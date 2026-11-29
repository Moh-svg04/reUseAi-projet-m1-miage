package fr.miage.revive.socle.application.port.out;

import fr.miage.revive.socle.domain.model.*;
import java.util.List;
import java.util.Optional;

/** Persistance des véhicules. Implémenté par l'adaptateur JPA. */
public interface VehiculeRepository {

    List<Vehicule> lister();

    Optional<Vehicule> trouver(Long id);

    /** Crée (id null) ou met à jour, puis renvoie l'objet avec son id. */
    Vehicule enregistrer(Vehicule vehicule);

    List<Vehicule> listerDisponibles();

    boolean referenceExiste(String reference);

    boolean immatriculationExiste(String immatriculation);
}
