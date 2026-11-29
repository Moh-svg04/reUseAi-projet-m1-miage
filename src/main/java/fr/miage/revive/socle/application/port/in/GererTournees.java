package fr.miage.revive.socle.application.port.in;

import fr.miage.revive.socle.domain.model.StatutTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import java.util.List;

/** Tournées partagées : F06 et F11 les créent, F08 les planifie, F15 les compare. */
public interface GererTournees {

    List<Tournee> lister();

    Tournee trouver(Long id);

    Tournee creer(Tournee tournee);

    Tournee changerStatut(Long id, StatutTournee statut);
}
