package fr.miage.revive.optimisationtournee.adapter.in.web;

import fr.miage.revive.optimisationtournee.application.port.in.OptimiserTournees;
import jakarta.validation.Valid;
import java.net.URI;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

/**
 * F06 — Optimisation d'une tournée multi-étapes (plus proche voisin + 2-opt).
 * <ul>
 *   <li>{@code POST /api/v1/optimisations-tournee} {"tourneeId": …} : crée la tournée optimisée (201 + Location) ;
 *       404 tournée inconnue ; 409 tournée en cours, terminée ou annulée, ou une seule adresse ; 400 corps invalide ;</li>
 *   <li>{@code GET /api/v1/optimisations-tournee} : l'historique ; {@code GET …/{id}} : une optimisation (404) ;</li>
 *   <li>{@code POST /api/v1/optimisations-tournee/tournees-exemple} : crée jusqu'à 3 tournées de démo de 5 adresses
 *       (201 + la liste) ; 409 s'il y a moins de 2 collectes à planifier.</li>
 * </ul>
 * POST pour l'optimisation : elle crée des ressources (la tournée F06 et la ligne d'historique).
 * Les erreurs sont en problem+json (GestionnaireErreurs du socle).
 */
@RestController
@RequestMapping("/api/v1/optimisations-tournee")
public class OptimisationTourneeController {

    private final OptimiserTournees optimiserTournees;

    public OptimisationTourneeController(OptimiserTournees optimiserTournees) {
        this.optimiserTournees = optimiserTournees;
    }

    @PostMapping
    public ResponseEntity<OptimisationTourneeReponse> optimiser(@Valid @RequestBody DemandeOptimisationRequete demande) {
        OptimisationTourneeReponse optimisation =
                OptimisationTourneeReponse.depuis(optimiserTournees.optimiser(demande.tourneeId()));
        URI location = ServletUriComponentsBuilder.fromCurrentRequest().path("/{id}")
                .buildAndExpand(optimisation.id()).toUri();
        return ResponseEntity.created(location).body(optimisation);
    }

    @GetMapping
    public List<OptimisationTourneeReponse> lister() {
        return optimiserTournees.lister().stream().map(OptimisationTourneeReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public OptimisationTourneeReponse trouver(@PathVariable Long id) {
        return OptimisationTourneeReponse.depuis(optimiserTournees.trouver(id));
    }

    /** Crée plusieurs tournées à la fois : 201 avec la liste (chacune se relit par GET /api/v1/tournees/{id}). */
    @PostMapping("/tournees-exemple")
    public ResponseEntity<List<TourneeExempleReponse>> creerTourneesExemple() {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(optimiserTournees.creerTourneesExemple().stream().map(TourneeExempleReponse::depuis).toList());
    }
}
