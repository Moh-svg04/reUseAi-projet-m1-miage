package fr.miage.revive.socle.application.service;

import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.Zone;
import java.util.List;

public class ReferentielService implements ConsulterReferentiel {

    private final ReferentielRepository referentiel;

    public ReferentielService(ReferentielRepository referentiel) {
        this.referentiel = referentiel;
    }

    @Override
    public List<CategorieObjet> categories() {
        return referentiel.categories();
    }

    @Override
    public List<Zone> zones() {
        return referentiel.zones();
    }

    @Override
    public List<Depot> depots() {
        return referentiel.depots();
    }

    @Override
    public Depot depot(Long id) {
        return referentiel.depot(id).orElseThrow(() -> new RessourceIntrouvableException("Dépôt", id));
    }
}
