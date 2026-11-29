package fr.miage.revive.socle.application.port.in;

import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.Zone;
import java.util.List;

/** Données de référence : catégories d'objets, zones géographiques et dépôts. */
public interface ConsulterReferentiel {

    List<CategorieObjet> categories();

    List<Zone> zones();

    List<Depot> depots();

    /** @throws fr.miage.revive.socle.domain.exception.RessourceIntrouvableException si le dépôt n'existe pas */
    Depot depot(Long id);
}
