package fr.miage.revive.socle.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import fr.miage.revive.socle.domain.model.StatutLot;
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

/** Entité pivot : les lots d'objets. */
@RestController
@RequestMapping("/api/v1/lots")
public class LotObjetController {

    private final GererLotsObjets lots;

    public LotObjetController(GererLotsObjets lots) {
        this.lots = lots;
    }

    /** GET /api/v1/lots?statut=EN_STOCK (filtre facultatif). */
    @GetMapping
    public List<LotObjetReponse> lister(@RequestParam(required = false) String statut) {
        StatutLot filtre = statut == null ? null : valeurParmi(StatutLot.class, statut, "statut");
        return lots.lister(filtre).stream().map(LotObjetReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public LotObjetReponse trouver(@PathVariable Long id) {
        return LotObjetReponse.depuis(lots.trouver(id));
    }

    @PostMapping
    public ResponseEntity<LotObjetReponse> creer(@Valid @RequestBody LotObjetRequete requete) {
        LotObjetReponse cree = LotObjetReponse.depuis(lots.creer(requete.versDomaine()));
        return Reponses.creee(cree.id(), cree);
    }

    @PatchMapping("/{id}/statut")
    public LotObjetReponse changerStatut(@PathVariable Long id, @Valid @RequestBody ChangementStatutRequete requete) {
        StatutLot statut = valeurParmi(StatutLot.class, requete.statut(), "statut");
        return LotObjetReponse.depuis(lots.changerStatut(id, statut));
    }
}
