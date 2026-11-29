package fr.miage.revive.socle.application.port.in;

import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import java.util.List;

/** Cas d'utilisation sur les points de collecte. Point d'entrée des features pour lire les collectes. */
public interface GererCollectes {

    /** @param statut filtre facultatif (null = toutes) */
    List<Collecte> lister(StatutCollecte statut);

    List<Collecte> listerParCampagne(Long campagneId);

    Collecte trouver(Long id);

    Collecte creer(Collecte collecte);

    Collecte changerStatut(Long id, StatutCollecte statut);
}
