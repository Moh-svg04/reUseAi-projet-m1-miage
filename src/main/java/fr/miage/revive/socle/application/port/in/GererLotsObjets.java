package fr.miage.revive.socle.application.port.in;

import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutLot;
import java.util.List;

/** Cas d'utilisation sur l'entité pivot. Point d'entrée des features pour lire les lots d'objets. */
public interface GererLotsObjets {

    /** @param statut filtre facultatif (null = tous) */
    List<LotObjet> lister(StatutLot statut);

    List<LotObjet> listerParCollecte(Long collecteId);

    LotObjet trouver(Long id);

    LotObjet creer(LotObjet lot);

    LotObjet changerStatut(Long id, StatutLot statut);
}
