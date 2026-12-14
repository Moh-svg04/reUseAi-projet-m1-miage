package fr.miage.revive.optimisationtournee.adapter.in.web;

import fr.miage.revive.optimisationtournee.domain.model.OptimisationTournee;
import java.time.LocalDateTime;

/**
 * Une optimisation : les deux tournées (l'ancienne, passée ANNULEE, et la nouvelle d'origine « F06 »),
 * les kilomètres des trois ordres comparés, la mesure utilisée et les alertes de limites.
 * L'ordre de passage et les collectes se lisent par l'API du socle (GET /api/v1/tournees/{id}).
 */
public record OptimisationTourneeReponse(Long id, Long tourneeOrigineId, Long tourneeOptimiseeId,
        LocalDateTime dateCalcul, double kmOrdreSaisi, double kmSaisiDeuxOpt, double kmVoisinDeuxOpt, double kmApres,
        double kmGagnes, String methodeGagnante, String mesure, int trajetsVolOiseau, int trajetsTotal,
        int dureeConduiteMin, int dureeServiceMin, boolean alerteDuree, boolean alerteDistance,
        int limiteConduiteMin, double limiteKm) {

    static OptimisationTourneeReponse depuis(OptimisationTournee o) {
        return new OptimisationTourneeReponse(o.id(), o.tourneeOrigineId(), o.tourneeOptimiseeId(), o.dateCalcul(),
                o.kmOrdreSaisi(), o.kmSaisiDeuxOpt(), o.kmVoisinDeuxOpt(), o.kmApres(), o.kmGagnes(),
                o.methodeGagnante().name(), o.mesure().name(), o.trajetsVolOiseau(), o.trajetsTotal(),
                o.dureeConduiteMin(), o.dureeServiceMin(), o.alerteDuree(), o.alerteDistance(),
                OptimisationTournee.LIMITE_CONDUITE_MIN, OptimisationTournee.LIMITE_KM);
    }
}
