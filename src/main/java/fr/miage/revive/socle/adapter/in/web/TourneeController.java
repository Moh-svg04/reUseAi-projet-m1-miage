package fr.miage.revive.socle.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.socle.application.port.in.GererTournees;
import fr.miage.revive.socle.domain.model.StatutTournee;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/tournees")
public class TourneeController {

    private final GererTournees tournees;

    public TourneeController(GererTournees tournees) {
        this.tournees = tournees;
    }

    @GetMapping
    public List<TourneeReponse> lister() {
        return tournees.lister().stream().map(TourneeReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public TourneeReponse trouver(@PathVariable Long id) {
        return TourneeReponse.depuis(tournees.trouver(id));
    }

    @PostMapping
    public ResponseEntity<TourneeReponse> creer(@Valid @RequestBody TourneeRequete requete) {
        TourneeReponse creee = TourneeReponse.depuis(tournees.creer(requete.versDomaine()));
        return Reponses.creee(creee.id(), creee);
    }

    @PatchMapping("/{id}/statut")
    public TourneeReponse changerStatut(@PathVariable Long id, @Valid @RequestBody ChangementStatutRequete requete) {
        StatutTournee statut = valeurParmi(StatutTournee.class, requete.statut(), "statut");
        return TourneeReponse.depuis(tournees.changerStatut(id, statut));
    }
}
