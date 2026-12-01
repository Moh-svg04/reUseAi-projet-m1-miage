package fr.miage.revive.regroupement.application.service;

import fr.miage.revive.regroupement.domain.model.ParametresDbscan;
import fr.miage.revive.regroupement.domain.model.ResultatRegroupement;
import fr.miage.revive.regroupement.domain.service.AlgorithmeDbscan;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import java.util.List;

public class RegroupementService {

    private final GererCollectes gererCollectes;
    private final AlgorithmeDbscan algorithmeDbscan;

    public RegroupementService(GererCollectes gererCollectes) {
        this.gererCollectes = gererCollectes;
        this.algorithmeDbscan = new AlgorithmeDbscan();
    }

    public ResultatRegroupement regrouperCollectesAPlanifier(ParametresDbscan parametres) {
        List<Collecte> aPlanifier = gererCollectes.lister(StatutCollecte.A_PLANIFIER);
        return algorithmeDbscan.regrouper(aPlanifier, parametres);
    }
}