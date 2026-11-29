package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.application.port.in.GererEquipes;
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
@RequestMapping("/api/v1/equipes")
public class EquipeController {

    private final GererEquipes equipes;

    public EquipeController(GererEquipes equipes) {
        this.equipes = equipes;
    }

    @GetMapping
    public List<EquipeReponse> lister() {
        return equipes.lister().stream().map(EquipeReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public EquipeReponse trouver(@PathVariable Long id) {
        return EquipeReponse.depuis(equipes.trouver(id));
    }

    @PostMapping
    public ResponseEntity<EquipeReponse> creer(@Valid @RequestBody EquipeRequete requete) {
        EquipeReponse creee = EquipeReponse.depuis(equipes.creer(requete.versDomaine()));
        return Reponses.creee(creee.id(), creee);
    }
}
