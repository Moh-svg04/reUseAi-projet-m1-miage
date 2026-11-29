package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.Zone;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;

@Component
class ReferentielPersistenceAdapter implements ReferentielRepository {

    private static final Sort PAR_ID = Sort.by("id");

    private final CategorieObjetJpaRepository categories;
    private final ZoneJpaRepository zones;
    private final DepotJpaRepository depots;

    ReferentielPersistenceAdapter(CategorieObjetJpaRepository categories, ZoneJpaRepository zones, DepotJpaRepository depots) {
        this.categories = categories;
        this.zones = zones;
        this.depots = depots;
    }

    @Override
    public List<CategorieObjet> categories() {
        return categories.findAll(PAR_ID).stream().map(CategorieObjetEntity::versDomaine).toList();
    }

    @Override
    public List<Zone> zones() {
        return zones.findAll(PAR_ID).stream().map(ZoneEntity::versDomaine).toList();
    }

    @Override
    public List<Depot> depots() {
        return depots.findAll(PAR_ID).stream().map(DepotEntity::versDomaine).toList();
    }

    @Override
    public Optional<Depot> depot(Long id) {
        return depots.findById(id).map(DepotEntity::versDomaine);
    }

    @Override
    public boolean categorieExiste(Long id) {
        return categories.existsById(id);
    }

    @Override
    public boolean zoneExiste(Long id) {
        return zones.existsById(id);
    }
}
