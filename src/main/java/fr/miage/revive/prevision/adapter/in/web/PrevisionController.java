package fr.miage.revive.prevision.adapter.in.web;

import fr.miage.revive.prevision.application.port.in.PrevoirDemande;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * F01 — Prévision de la demande par zone.
 * <p>
 * {@code GET /api/v1/previsions?zoneId=1&horizon=4}
 * <ul>
 *   <li>200 : une prévision par catégorie (méthode utilisée, semaines prévues, évaluation) ;</li>
 *   <li>400 : paramètre manquant, ou horizon hors de 1 à 12 ;</li>
 *   <li>404 : zone inconnue.</li>
 * </ul>
 * Les erreurs sont traduites en problem+json par GestionnaireErreurs (socle) et par Spring.
 * GET car la prévision est calculée à la demande sans rien enregistrer : la requête est sans effet de bord.
 */
@RestController
@RequestMapping("/api/v1/previsions")
public class PrevisionController {

    private final PrevoirDemande prevoirDemande;

    public PrevisionController(PrevoirDemande prevoirDemande) {
        this.prevoirDemande = prevoirDemande;
    }

    @GetMapping
    public PrevisionsReponse prevoir(@RequestParam Long zoneId, @RequestParam int horizon) {
        return new PrevisionsReponse(zoneId, horizon,
                prevoirDemande.prevoir(zoneId, horizon).stream().map(PrevisionCategorieReponse::depuis).toList());
    }
}
