package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererBesoins;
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
@RequestMapping("/api/v1/associations")
public class AssociationController {

    private final GererAssociations associations;
    private final GererBesoins besoins;

    public AssociationController(GererAssociations associations, GererBesoins besoins) {
        this.associations = associations;
        this.besoins = besoins;
    }

    @GetMapping
    public List<AssociationReponse> lister() {
        return associations.lister().stream().map(AssociationReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public AssociationReponse trouver(@PathVariable Long id) {
        return AssociationReponse.depuis(associations.trouver(id));
    }

    @GetMapping("/{id}/besoins")
    public List<BesoinReponse> besoins(@PathVariable Long id) {
        return besoins.listerParAssociation(id).stream().map(BesoinReponse::depuis).toList();
    }

    @PostMapping
    public ResponseEntity<AssociationReponse> creer(@Valid @RequestBody AssociationRequete requete) {
        AssociationReponse creee = AssociationReponse.depuis(associations.creer(requete.versDomaine()));
        return Reponses.creee(creee.id(), creee);
    }
}
