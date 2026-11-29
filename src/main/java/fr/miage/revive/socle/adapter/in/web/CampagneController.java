package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.application.port.in.GererCampagnes;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/campagnes")
public class CampagneController {

    private final GererCampagnes campagnes;

    public CampagneController(GererCampagnes campagnes) {
        this.campagnes = campagnes;
    }

    @GetMapping
    public List<CampagneReponse> lister() {
        return campagnes.lister().stream().map(CampagneReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public CampagneReponse trouver(@PathVariable Long id) {
        return CampagneReponse.depuis(campagnes.trouver(id));
    }

    @PostMapping
    public ResponseEntity<CampagneReponse> creer(@Valid @RequestBody CampagneRequete requete) {
        CampagneReponse creee = CampagneReponse.depuis(campagnes.creer(requete.versDomaine()));
        return Reponses.creee(creee.id(), creee);
    }
}
