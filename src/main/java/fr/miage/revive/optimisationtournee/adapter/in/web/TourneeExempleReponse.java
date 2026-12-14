package fr.miage.revive.optimisationtournee.adapter.in.web;

import fr.miage.revive.socle.domain.model.Tournee;
import java.time.LocalDate;
import java.util.List;

/** La tournée d'exemple créée pour la démo (F06 ne réutilise pas les DTO du socle : règle d'architecture). */
public record TourneeExempleReponse(Long id, String reference, LocalDate dateTournee, Long depotId, String statut,
        String origine, List<Long> collectesOrdonnees) {

    static TourneeExempleReponse depuis(Tournee t) {
        return new TourneeExempleReponse(t.id(), t.reference(), t.dateTournee(), t.depotId(), t.statut().name(),
                t.origine(), t.collectesOrdonnees());
    }
}
