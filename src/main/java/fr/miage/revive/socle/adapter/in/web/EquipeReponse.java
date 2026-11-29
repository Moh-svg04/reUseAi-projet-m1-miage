package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Equipe;

public record EquipeReponse(Long id, String reference, String nom, int effectif, boolean disponible, Long depotId) {

    static EquipeReponse depuis(Equipe e) {
        return new EquipeReponse(e.id(), e.reference(), e.nom(), e.effectif(), e.disponible(), e.depotId());
    }
}
