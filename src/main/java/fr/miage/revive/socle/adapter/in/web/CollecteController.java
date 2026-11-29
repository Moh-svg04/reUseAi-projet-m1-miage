package fr.miage.revive.socle.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import fr.miage.revive.socle.domain.model.StatutCollecte;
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
@RequestMapping("/api/v1/collectes")
public class CollecteController {

    private final GererCollectes collectes;
    private final GererLotsObjets lots;

    public CollecteController(GererCollectes collectes, GererLotsObjets lots) {
        this.collectes = collectes;
        this.lots = lots;
    }

    /** GET /api/v1/collectes?statut=A_PLANIFIER (filtre facultatif). */
    @GetMapping
    public List<CollecteReponse> lister(@RequestParam(required = false) String statut) {
        StatutCollecte filtre = statut == null ? null : valeurParmi(StatutCollecte.class, statut, "statut");
        return collectes.lister(filtre).stream().map(CollecteReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public CollecteReponse trouver(@PathVariable Long id) {
        return CollecteReponse.depuis(collectes.trouver(id));
    }

    @GetMapping("/{id}/lots")
    public List<LotObjetReponse> lots(@PathVariable Long id) {
        return lots.listerParCollecte(id).stream().map(LotObjetReponse::depuis).toList();
    }

    @PostMapping
    public ResponseEntity<CollecteReponse> creer(@Valid @RequestBody CollecteRequete requete) {
        CollecteReponse creee = CollecteReponse.depuis(collectes.creer(requete.versDomaine()));
        return Reponses.creee(creee.id(), creee);
    }

    @PatchMapping("/{id}/statut")
    public CollecteReponse changerStatut(@PathVariable Long id, @Valid @RequestBody ChangementStatutRequete requete) {
        StatutCollecte statut = valeurParmi(StatutCollecte.class, requete.statut(), "statut");
        return CollecteReponse.depuis(collectes.changerStatut(id, statut));
    }
}
