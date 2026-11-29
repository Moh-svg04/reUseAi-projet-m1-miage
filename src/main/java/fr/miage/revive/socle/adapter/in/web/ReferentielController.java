package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.adapter.in.web.ReferentielDtos.CategorieReponse;
import fr.miage.revive.socle.adapter.in.web.ReferentielDtos.DepotReponse;
import fr.miage.revive.socle.adapter.in.web.ReferentielDtos.ZoneReponse;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** Données de référence, en lecture seule (elles évoluent par migration Flyway). */
@RestController
@RequestMapping("/api/v1")
public class ReferentielController {

    private final ConsulterReferentiel referentiel;

    public ReferentielController(ConsulterReferentiel referentiel) {
        this.referentiel = referentiel;
    }

    @GetMapping("/categories")
    public List<CategorieReponse> categories() {
        return referentiel.categories().stream().map(CategorieReponse::depuis).toList();
    }

    @GetMapping("/zones")
    public List<ZoneReponse> zones() {
        return referentiel.zones().stream().map(ZoneReponse::depuis).toList();
    }

    @GetMapping("/depots")
    public List<DepotReponse> depots() {
        return referentiel.depots().stream().map(DepotReponse::depuis).toList();
    }

    @GetMapping("/depots/{id}")
    public DepotReponse depot(@PathVariable Long id) {
        return DepotReponse.depuis(referentiel.depot(id));
    }
}
