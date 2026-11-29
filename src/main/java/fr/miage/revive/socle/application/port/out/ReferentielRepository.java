package fr.miage.revive.socle.application.port.out;

import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.Zone;
import java.util.List;
import java.util.Optional;

/** Lecture des données de référence (catégories, zones, dépôts). */
public interface ReferentielRepository {

    List<CategorieObjet> categories();

    List<Zone> zones();

    List<Depot> depots();

    Optional<Depot> depot(Long id);

    boolean categorieExiste(Long id);

    boolean zoneExiste(Long id);
}
