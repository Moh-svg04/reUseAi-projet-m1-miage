package fr.miage.revive.affectationequipes.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.affectationequipes.adapter.in.web.AffectationDtos.AffectationReponse;
import fr.miage.revive.affectationequipes.adapter.in.web.AffectationDtos.ComparaisonReponse;
import fr.miage.revive.affectationequipes.adapter.in.web.AffectationDtos.JourReponse;
import fr.miage.revive.affectationequipes.application.port.in.AffecterCollectes;
import fr.miage.revive.affectationequipes.domain.algo.MethodeAffectation;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * F07 — Affectation des collectes aux équipes (flot de coût minimum).
 * <ul>
 *   <li>{@code GET /api/v1/affectations-equipes?jour=2026-12-15&methode=FLOT|GLOUTON} : 200, 400 (jour ou méthode
 *       invalide) ;</li>
 *   <li>{@code GET /api/v1/affectations-equipes/comparaison?jour=2026-12-15} : flot et glouton côte à côte ;</li>
 *   <li>{@code GET /api/v1/affectations-equipes/jours} : jours qui ont des collectes à planifier.</li>
 * </ul>
 * GET : le calcul ne modifie rien en base, il peut être rejoué.
 */
@RestController
@RequestMapping("/api/v1/affectations-equipes")
public class AffectationEquipesController {

    private final AffecterCollectes affecterCollectes;

    public AffectationEquipesController(AffecterCollectes affecterCollectes) {
        this.affecterCollectes = affecterCollectes;
    }

    @GetMapping
    public AffectationReponse affecter(@RequestParam(required = false) String jour,
            @RequestParam(defaultValue = "FLOT") String methode) {
        return AffectationReponse.depuis(
                affecterCollectes.affecter(lireJour(jour), valeurParmi(MethodeAffectation.class, methode, "la méthode")));
    }

    @GetMapping("/comparaison")
    public ComparaisonReponse comparer(@RequestParam(required = false) String jour) {
        LocalDate date = lireJour(jour);
        AffectationReponse flot = AffectationReponse.depuis(affecterCollectes.affecter(date, MethodeAffectation.FLOT));
        AffectationReponse glouton = AffectationReponse.depuis(affecterCollectes.affecter(date, MethodeAffectation.GLOUTON));
        return new ComparaisonReponse(date, flot, glouton, flot.collectesAffectees() - glouton.collectesAffectees(),
                Math.round((glouton.coutTotalEuros() - flot.coutTotalEuros()) * 100) / 100.0);
    }

    /** Le jour est lu comme un texte et vérifié ici (comme F08), pour qu'une erreur soit un 400 problem+json. */
    private static LocalDate lireJour(String jour) {
        if (jour == null || jour.isBlank()) {
            throw new DonneeInvalideException("le jour est obligatoire (format AAAA-MM-JJ)");
        }
        try {
            return LocalDate.parse(jour.trim());
        } catch (DateTimeParseException e) {
            throw new DonneeInvalideException("le jour « " + jour + " » n'est pas une date au format AAAA-MM-JJ");
        }
    }

    @GetMapping("/jours")
    public List<JourReponse> jours() {
        return affecterCollectes.jours().stream().map(j -> new JourReponse(j.jour(), j.nombreCollectes())).toList();
    }
}
