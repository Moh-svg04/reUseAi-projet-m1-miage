package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.application.port.in.GererVehicules;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/vehicules")
public class VehiculeController {

    private final GererVehicules vehicules;

    public VehiculeController(GererVehicules vehicules) {
        this.vehicules = vehicules;
    }

    /** GET /api/v1/vehicules?disponible=true pour ne garder que les véhicules disponibles. */
    @GetMapping
    public List<VehiculeReponse> lister(@RequestParam(defaultValue = "false") boolean disponible) {
        return vehicules.lister(disponible).stream().map(VehiculeReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public VehiculeReponse trouver(@PathVariable Long id) {
        return VehiculeReponse.depuis(vehicules.trouver(id));
    }

    @PostMapping
    public ResponseEntity<VehiculeReponse> creer(@Valid @RequestBody VehiculeRequete requete) {
        VehiculeReponse cree = VehiculeReponse.depuis(vehicules.creer(requete.versDomaine()));
        return Reponses.creee(cree.id(), cree);
    }
}
