package fr.miage.revive.socle.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.socle.application.port.in.GererBesoins;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/besoins")
public class BesoinController {

    private final GererBesoins besoins;

    public BesoinController(GererBesoins besoins) {
        this.besoins = besoins;
    }

    /** GET /api/v1/besoins?statut=OUVERT (filtre facultatif). */
    @GetMapping
    public List<BesoinReponse> lister(@RequestParam(required = false) String statut) {
        StatutBesoin filtre = statut == null ? null : valeurParmi(StatutBesoin.class, statut, "statut");
        return besoins.lister(filtre).stream().map(BesoinReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public BesoinReponse trouver(@PathVariable Long id) {
        return BesoinReponse.depuis(besoins.trouver(id));
    }

    @PostMapping
    public ResponseEntity<BesoinReponse> creer(@Valid @RequestBody BesoinRequete requete) {
        BesoinReponse cree = BesoinReponse.depuis(besoins.creer(requete.versDomaine()));
        return Reponses.creee(cree.id(), cree);
    }

    @PatchMapping("/{id}/statut")
    public BesoinReponse changerStatut(@PathVariable Long id, @Valid @RequestBody ChangementStatutRequete requete) {
        StatutBesoin statut = valeurParmi(StatutBesoin.class, requete.statut(), "statut");
        return BesoinReponse.depuis(besoins.changerStatut(id, statut));
    }
}
