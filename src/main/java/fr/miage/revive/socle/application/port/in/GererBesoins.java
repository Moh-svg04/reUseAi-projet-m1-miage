package fr.miage.revive.socle.application.port.in;

import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import java.util.List;

/** Besoins des associations : données d'entrée de F01, F02, F09 et F13. */
public interface GererBesoins {

    /** @param statut filtre facultatif (null = tous) */
    List<Besoin> lister(StatutBesoin statut);

    List<Besoin> listerParAssociation(Long associationId);

    Besoin trouver(Long id);

    Besoin creer(Besoin besoin);

    Besoin changerStatut(Long id, StatutBesoin statut);
}
