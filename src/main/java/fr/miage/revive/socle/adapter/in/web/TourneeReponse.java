package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Tournee;
import java.time.LocalDate;
import java.util.List;

public record TourneeReponse(Long id, String reference, LocalDate dateTournee, Long depotId, Long vehiculeId, Long equipeId,
        String statut, String origine, List<Long> collectesOrdonnees) {

    static TourneeReponse depuis(Tournee t) {
        return new TourneeReponse(t.id(), t.reference(), t.dateTournee(), t.depotId(), t.vehiculeId(), t.equipeId(),
                t.statut().name(), t.origine(), t.collectesOrdonnees());
    }
}
