package fr.miage.revive.prevision.adapter.in.web;

import fr.miage.revive.prevision.domain.model.PrevisionCategorie;
import java.util.List;

/** methode : REGRESSION, BASELINE ou REPLI_AUTRES_ZONES ; evaluation : null quand elle n'a pas de sens. */
public record PrevisionCategorieReponse(Long categorieId, String methode, List<SemainePrevueReponse> semaines,
        EvaluationReponse evaluation) {

    static PrevisionCategorieReponse depuis(PrevisionCategorie p) {
        return new PrevisionCategorieReponse(p.categorieId(), p.methode().name(),
                p.semaines().stream().map(SemainePrevueReponse::depuis).toList(), EvaluationReponse.depuis(p.evaluation()));
    }
}
