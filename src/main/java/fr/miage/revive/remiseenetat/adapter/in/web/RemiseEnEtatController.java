package fr.miage.revive.remiseenetat.adapter.in.web;

import fr.miage.revive.remiseenetat.application.port.in.GererRemisesEnEtat;
import fr.miage.revive.remiseenetat.domain.model.*;

import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;

import java.net.URI;
import java.util.List;
import java.util.NoSuchElementException;

@RestController
@RequestMapping("/api/v1/remises-en-etat")
public class RemiseEnEtatController {

    private final GererRemisesEnEtat service;

    public RemiseEnEtatController(GererRemisesEnEtat service) {
        this.service = service;
    }

    public record CoutRequete(
        @NotNull @Positive Long lotId,
        @NotNull @PositiveOrZero Integer coutEuros
    ) {}

    public record Requete(
        @NotNull @PositiveOrZero Integer budgetEuros,
        @NotNull List<@NotNull @Valid CoutRequete> couts
    ) {}

    public record Reponse(
        Long id,
        int budgetEuros,
        int coutTotal,
        long valeurTotale,
        int budgetRestant,
        int nombreLots,
        List<LigneSelection> lignes
    ) {
        static Reponse depuis(SelectionReparation s) {
            return new Reponse(
                s.id(),
                s.budgetEuros(),
                s.coutTotal(),
                s.valeurTotale(),
                s.budgetRestant(),
                s.nombreLots(),
                s.lignes()
            );
        }
    }

    @PostMapping
    public ResponseEntity<Reponse> generer(
            @Valid @RequestBody Requete requete) {

        var couts = requete.couts().stream()
            .map(c -> new CoutReparation(
                c.lotId(), c.coutEuros()))
            .toList();

        var resultat = service.generer(
            requete.budgetEuros(), couts);

        return ResponseEntity.created(
            URI.create("/api/v1/remises-en-etat/" + resultat.id())
        ).body(Reponse.depuis(resultat));
    }

    @GetMapping
    public List<Reponse> lister() {
        return service.lister().stream()
            .map(Reponse::depuis)
            .toList();
    }

    @GetMapping("/{id}")
    public Reponse trouver(@PathVariable Long id) {
        return Reponse.depuis(service.trouver(id));
    }

    @ExceptionHandler(IllegalArgumentException.class)
    public void erreurValidation(IllegalArgumentException e) {
        throw new ResponseStatusException(
            HttpStatus.BAD_REQUEST, e.getMessage());
    }

    @ExceptionHandler(NoSuchElementException.class)
    public void introuvable(NoSuchElementException e) {
        throw new ResponseStatusException(
            HttpStatus.NOT_FOUND, e.getMessage());
    }
}
