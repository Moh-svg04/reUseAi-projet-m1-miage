package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Besoin;
import java.time.LocalDate;

public record BesoinReponse(Long id, Long associationId, Long categorieId, int quantite, int priorite, LocalDate dateBesoin,
        LocalDate dateLimite, String statut) {

    static BesoinReponse depuis(Besoin b) {
        return new BesoinReponse(b.id(), b.associationId(), b.categorieId(), b.quantite(), b.priorite(), b.dateBesoin(),
                b.dateLimite(), b.statut().name());
    }
}
