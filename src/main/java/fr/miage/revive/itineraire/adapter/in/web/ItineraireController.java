package fr.miage.revive.itineraire.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.itineraire.adapter.in.web.ItineraireDtos.EtatReseauReponse;
import fr.miage.revive.itineraire.adapter.in.web.ItineraireDtos.ItineraireReponse;
import fr.miage.revive.itineraire.adapter.in.web.ItineraireDtos.LieuReponse;
import fr.miage.revive.itineraire.application.port.in.CalculerItineraire;
import fr.miage.revive.itineraire.domain.algo.Algorithme;
import fr.miage.revive.itineraire.domain.model.Critere;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * F04 — Plus court itinéraire entre deux lieux.
 * <ul>
 *   <li>{@code GET /api/v1/itineraires?depart=DEP-NORD&arrivee=COL-005&critere=DISTANCE&algorithme=DIJKSTRA}
 *       <ul>
 *         <li>200 : distance, durée, nœuds explorés et tracé (points à relier sur la carte) ;</li>
 *         <li>400 : paramètre manquant, critère ou algorithme inconnu, lieu hors de la zone couverte ;</li>
 *         <li>404 : lieu inconnu, ou aucun chemin entre les deux lieux ;</li>
 *         <li>409 : réseau routier pas encore importé.</li>
 *       </ul>
 *   </li>
 *   <li>{@code GET /api/v1/itineraires/lieux} : les lieux que l'on peut relier ;</li>
 *   <li>{@code GET /api/v1/itineraires/reseau} : taille du réseau routier chargé.</li>
 * </ul>
 * GET car le calcul ne modifie rien : la requête est sans effet de bord et peut être rejouée.
 * Les erreurs sont traduites en problem+json par GestionnaireErreurs (socle).
 */
@RestController
@RequestMapping("/api/v1/itineraires")
public class ItineraireController {

    private final CalculerItineraire calculerItineraire;

    public ItineraireController(CalculerItineraire calculerItineraire) {
        this.calculerItineraire = calculerItineraire;
    }

    @GetMapping
    public ItineraireReponse calculer(
            @RequestParam String depart,
            @RequestParam String arrivee,
            @RequestParam(defaultValue = "DISTANCE") String critere,
            @RequestParam(defaultValue = "DIJKSTRA") String algorithme) {
        return ItineraireReponse.depuis(calculerItineraire.entreLieux(depart, arrivee,
                valeurParmi(Critere.class, critere, "le critère"),
                valeurParmi(Algorithme.class, algorithme, "l'algorithme")));
    }

    @GetMapping("/lieux")
    public List<LieuReponse> lieux() {
        return calculerItineraire.lieux().stream().map(LieuReponse::depuis).toList();
    }

    @GetMapping("/reseau")
    public EtatReseauReponse reseau() {
        return EtatReseauReponse.depuis(calculerItineraire.etatReseau());
    }
}
