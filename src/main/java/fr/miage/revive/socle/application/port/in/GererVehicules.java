package fr.miage.revive.socle.application.port.in;

import fr.miage.revive.socle.domain.model.Vehicule;
import java.util.List;

public interface GererVehicules {

    List<Vehicule> lister(boolean disponiblesSeulement);

    Vehicule trouver(Long id);

    Vehicule creer(Vehicule vehicule);
}
