package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Collecte;
import java.time.LocalDate;
import java.time.LocalTime;

public record CollecteReponse(Long id, String reference, Long campagneId, AdresseDto adresse, LocalDate dateCollecte,
        LocalTime creneauDebut, LocalTime creneauFin, int dureeServiceMin, int coutEstimeEuros, String statut) {

    static CollecteReponse depuis(Collecte c) {
        return new CollecteReponse(c.id(), c.reference(), c.campagneId(), AdresseDto.depuis(c.adresse()), c.dateCollecte(),
                c.creneau().debut(), c.creneau().fin(), c.dureeServiceMin(), c.coutEstimeEuros(), c.statut().name());
    }
}
