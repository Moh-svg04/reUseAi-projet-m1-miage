package fr.miage.revive.regroupement.adapter.in.web;

import fr.miage.revive.regroupement.application.service.RegroupementService;
import fr.miage.revive.regroupement.domain.model.GroupeCollectes;
import fr.miage.revive.regroupement.domain.model.ParametresDbscan;
import fr.miage.revive.regroupement.domain.model.ResultatRegroupement;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/regroupements")
public class RegroupementController {

    private final RegroupementService regroupementService;

    public RegroupementController(RegroupementService regroupementService) {
        this.regroupementService = regroupementService;
    }

    @GetMapping
    public RegroupementResponse obtenirRegroupements(
            @RequestParam(required = false) Double rayonKm,
            @RequestParam(required = false) Integer minPoints) {

        ParametresDbscan defaut = ParametresDbscan.parDefaut();
        ParametresDbscan parametres = new ParametresDbscan(
                rayonKm != null ? rayonKm : defaut.rayonKm(),
                minPoints != null ? minPoints : defaut.minPoints()
        );

        ResultatRegroupement resultat = regroupementService.regrouperCollectesAPlanifier(parametres);
        return RegroupementResponse.depuis(resultat);
    }

    public record PointResponse(Long id, Coordonnees position) {
        static PointResponse depuis(Collecte collecte) {
            return new PointResponse(collecte.id(), collecte.adresse().coordonnees());
        }
    }

    public record GroupeResponse(int numero, List<PointResponse> points) {
        static GroupeResponse depuis(GroupeCollectes groupe) {
            return new GroupeResponse(
                    groupe.numero(),
                    groupe.collectes().stream().map(PointResponse::depuis).toList()
            );
        }
    }

    public record RegroupementResponse(List<GroupeResponse> groupes, List<PointResponse> pointsIsoles) {
        static RegroupementResponse depuis(ResultatRegroupement resultat) {
            return new RegroupementResponse(
                    resultat.groupes().stream().map(GroupeResponse::depuis).toList(),
                    resultat.collectesIsolees().stream().map(PointResponse::depuis).toList()
            );
        }
    }
}