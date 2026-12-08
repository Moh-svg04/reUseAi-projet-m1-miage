package fr.miage.revive.planification.adapter.in.web;

import fr.miage.revive.planification.domain.model.Passage;
import java.time.LocalTime;

/** Une collecte placée : équipe, ordre de passage, heure d'arrivée, début et fin du service. */
public record PassageReponse(Long collecteId, Long equipeId, int ordre, LocalTime arrivee, LocalTime debut, LocalTime fin) {

    static PassageReponse depuis(Passage p) {
        return new PassageReponse(p.collecteId(), p.equipeId(), p.ordre(), p.arrivee(), p.debut(), p.fin());
    }
}
