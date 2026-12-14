package fr.miage.revive.planification.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.planification.application.port.in.PlanifierCollectes;
import fr.miage.revive.planification.domain.model.MethodePlanification;
import fr.miage.revive.planification.domain.model.StatutPlanification;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import jakarta.validation.Valid;
import java.net.URI;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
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
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

/**
 * F08 — Planification des collectes avec créneaux horaires (programmation par contraintes).
 * <ul>
 *   <li>{@code POST /api/v1/planifications?jour=2026-12-15&methode=RECHERCHE} : calcule et enregistre un planning
 *       PROPOSE (201 + Location ; 400 si le jour est absent ou mal écrit, ou la méthode inconnue) ;</li>
 *   <li>{@code GET /api/v1/planifications}, {@code GET /api/v1/planifications/{id}} (404 si inconnu) ;</li>
 *   <li>{@code GET /api/v1/planifications/comparaison?jour=…} : glouton et recherche côte à côte, rien n'est enregistré ;</li>
 *   <li>{@code PATCH /api/v1/planifications/{id}/statut} : VALIDE ou ANNULE (400 si statut invalide,
 *       409 si le planning est déjà traité ou si une collecte n'est plus à planifier).</li>
 * </ul>
 * Le jour est lu comme un texte et vérifié ici, pour que toute erreur soit un 400 problem+json (GestionnaireErreurs).
 */
@RestController
@RequestMapping("/api/v1/planifications")
public class PlanificationController {

    private final PlanifierCollectes planifierCollectes;

    public PlanificationController(PlanifierCollectes planifierCollectes) {
        this.planifierCollectes = planifierCollectes;
    }

    @PostMapping
    public ResponseEntity<PlanificationReponse> planifier(@RequestParam(required = false) String jour,
            @RequestParam(defaultValue = "RECHERCHE") String methode) {
        PlanificationReponse planning = PlanificationReponse.depuis(planifierCollectes.planifier(
                lireJour(jour), valeurParmi(MethodePlanification.class, methode, "methode")));
        URI location = ServletUriComponentsBuilder.fromCurrentRequestUri().path("/{id}")
                .buildAndExpand(planning.id()).toUri();
        return ResponseEntity.created(location).body(planning);
    }

    @GetMapping
    public List<PlanificationReponse> lister() {
        return planifierCollectes.lister().stream().map(PlanificationReponse::depuis).toList();
    }

    @GetMapping("/comparaison")
    public ComparaisonReponse comparer(@RequestParam(required = false) String jour) {
        return ComparaisonReponse.depuis(planifierCollectes.comparer(lireJour(jour)));
    }

    @GetMapping("/{id}")
    public PlanificationReponse trouver(@PathVariable Long id) {
        return PlanificationReponse.depuis(planifierCollectes.trouver(id));
    }

    @PatchMapping("/{id}/statut")
    public PlanificationReponse changerStatut(@PathVariable Long id,
            @Valid @RequestBody ChangementStatutPlanificationRequete requete) {
        StatutPlanification statut = valeurParmi(StatutPlanification.class, requete.statut(), "statut");
        return PlanificationReponse.depuis(planifierCollectes.changerStatut(id, statut));
    }

    private static LocalDate lireJour(String jour) {
        texteObligatoire(jour, "le jour (paramètre jour=AAAA-MM-JJ)");
        try {
            return LocalDate.parse(jour.strip());
        } catch (DateTimeParseException malEcrit) {
            throw new DonneeInvalideException("le jour doit être écrit AAAA-MM-JJ : " + jour);
        }
    }
}
