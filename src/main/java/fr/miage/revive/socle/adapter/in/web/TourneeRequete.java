package fr.miage.revive.socle.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.socle.domain.model.StatutTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.time.LocalDate;
import java.util.List;

/** collectesOrdonnees : identifiants des collectes dans l'ordre de passage. origine par défaut : MANUELLE. */
public record TourneeRequete(
        @NotBlank String reference,
        @NotNull LocalDate dateTournee,
        @NotNull Long depotId,
        Long vehiculeId,
        Long equipeId,
        String statut,
        String origine,
        @NotNull List<Long> collectesOrdonnees) {

    Tournee versDomaine() {
        StatutTournee statutInitial = statut == null ? StatutTournee.BROUILLON : valeurParmi(StatutTournee.class, statut, "statut");
        String origineEffective = origine == null ? Tournee.ORIGINE_MANUELLE : origine;
        return new Tournee(null, reference, dateTournee, depotId, vehiculeId, equipeId, statutInitial, origineEffective,
                collectesOrdonnees);
    }
}
