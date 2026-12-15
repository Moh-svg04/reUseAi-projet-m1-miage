package fr.miage.revive.appariement.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.appariement.application.port.in.ApparierLots;
import fr.miage.revive.appariement.domain.model.StatutAppariement;
import jakarta.validation.Valid;
import java.net.URI;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

/**
 * F02 — Correspondance entre lots en stock et besoins ouverts (algorithme hongrois).
 * <ul>
 *   <li>{@code POST /api/v1/appariements} : calcule et enregistre un plan PROPOSE (201 + Location) ;</li>
 *   <li>{@code GET /api/v1/appariements}, {@code GET /api/v1/appariements/{id}} (404 si inconnu) ;</li>
 *   <li>{@code PATCH /api/v1/appariements/{id}/statut} : VALIDE ou ANNULE (400 si statut invalide,
 *       409 si le plan est déjà traité ou si un lot n'est plus en stock).</li>
 * </ul>
 * POST pour le calcul : il crée une ressource (le plan). Les erreurs sont en problem+json (GestionnaireErreurs).
 */
@RestController
@RequestMapping("/api/v1/appariements")
public class AppariementController {

    private final ApparierLots apparierLots;

    public AppariementController(ApparierLots apparierLots) {
        this.apparierLots = apparierLots;
    }

    @PostMapping
    public ResponseEntity<AppariementReponse> calculer() {
        AppariementReponse plan = AppariementReponse.depuis(apparierLots.calculer());
        URI location = ServletUriComponentsBuilder.fromCurrentRequest().path("/{id}").buildAndExpand(plan.id()).toUri();
        return ResponseEntity.created(location).body(plan);
    }

    @GetMapping
    public List<AppariementReponse> lister() {
        return apparierLots.lister().stream().map(AppariementReponse::depuis).toList();
    }

    @GetMapping("/{id}")
    public AppariementReponse trouver(@PathVariable Long id) {
        return AppariementReponse.depuis(apparierLots.trouver(id));
    }

    @PatchMapping("/{id}/statut")
    public AppariementReponse changerStatut(@PathVariable Long id,
            @Valid @RequestBody ChangementStatutAppariementRequete requete) {
        StatutAppariement statut = valeurParmi(StatutAppariement.class, requete.statut(), "statut");
        return AppariementReponse.depuis(apparierLots.changerStatut(id, statut));
    }
}
