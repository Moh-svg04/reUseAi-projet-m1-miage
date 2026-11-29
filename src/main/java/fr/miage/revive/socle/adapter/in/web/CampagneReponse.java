package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Campagne;
import java.time.LocalDate;

public record CampagneReponse(Long id, String reference, String nom, LocalDate dateDebut, LocalDate dateFin, String statut) {

    static CampagneReponse depuis(Campagne c) {
        return new CampagneReponse(c.id(), c.reference(), c.nom(), c.dateDebut(), c.dateFin(), c.statut().name());
    }
}
