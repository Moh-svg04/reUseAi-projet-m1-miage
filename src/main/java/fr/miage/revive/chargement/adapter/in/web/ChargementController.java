package fr.miage.revive.chargement.adapter.in.web;

import fr.miage.revive.chargement.application.port.in.GererChargements;
import fr.miage.revive.socle.application.port.in.GererVehicules;

import jakarta.validation.Valid;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;

import java.net.URI;
import java.util.List;
import java.util.NoSuchElementException;

@RestController
@RequestMapping("/api/v1/chargements")
public class ChargementController {

    private final GererChargements service;
    private final GererVehicules vehicules;

    public ChargementController(
            GererChargements service,
            GererVehicules vehicules) {
        this.service = service;
        this.vehicules = vehicules;
    }

    @PostMapping
    public ResponseEntity<ChargementReponse> generer(
            @Valid @RequestBody ChargementRequete requete) {

        var plan = service.generer(
                requete.lotIds(),
                requete.vehiculeIds());

        return ResponseEntity
                .created(URI.create(
                    "/api/v1/chargements/" + plan.id()))
                .body(ChargementReponse.depuis(plan, vehicules));
    }

    @GetMapping
    public List<ChargementReponse> lister() {
        return service.lister().stream()
                .map(p -> ChargementReponse.depuis(p, vehicules))
                .toList();
    }

    @GetMapping("/{id}")
    public ChargementReponse trouver(@PathVariable Long id) {
        return ChargementReponse.depuis(
                service.trouver(id), vehicules);
    }

    @ExceptionHandler(IllegalArgumentException.class)
    public ProblemDetail erreurRequete(
            IllegalArgumentException e) {
        return ProblemDetail.forStatusAndDetail(
                HttpStatus.BAD_REQUEST, e.getMessage());
    }

    @ExceptionHandler(NoSuchElementException.class)
    public ProblemDetail introuvable(
            NoSuchElementException e) {
        return ProblemDetail.forStatusAndDetail(
                HttpStatus.NOT_FOUND, e.getMessage());
    }
}
