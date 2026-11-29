package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

import java.time.LocalDate;
import java.util.HashSet;
import java.util.List;
import java.util.Objects;

/**
 * Tournée : suite ordonnée de collectes, partant d'un dépôt et y revenant (départ et retour implicites).
 * Partagée par F06 (optimisation), F08 (planification), F11 (replanification) et F15 (comparaison).
 * {@code origine} vaut « MANUELLE » ou le code de la feature qui l'a produite (ex. « F06 »).
 * Véhicule et équipe sont facultatifs : une tournée peut être créée avant d'être affectée.
 */
public record Tournee(
        Long id,
        String reference,
        LocalDate dateTournee,
        Long depotId,
        Long vehiculeId,
        Long equipeId,
        StatutTournee statut,
        String origine,
        List<Long> collectesOrdonnees) {

    public static final String ORIGINE_MANUELLE = "MANUELLE";

    public Tournee {
        reference = texteObligatoire(reference, "la référence de la tournée");
        obligatoire(dateTournee, "la date de la tournée");
        obligatoire(depotId, "le dépôt");
        obligatoire(statut, "le statut de la tournée");
        origine = texteObligatoire(origine, "l'origine de la tournée");
        obligatoire(collectesOrdonnees, "la liste des collectes");
        exiger(collectesOrdonnees.stream().noneMatch(Objects::isNull), "une étape de tournée doit désigner une collecte");
        exiger(new HashSet<>(collectesOrdonnees).size() == collectesOrdonnees.size(),
                "une collecte ne peut apparaître qu'une fois dans une tournée");
        collectesOrdonnees = List.copyOf(collectesOrdonnees);
    }

    public Tournee avecStatut(StatutTournee nouveauStatut) {
        return new Tournee(id, reference, dateTournee, depotId, vehiculeId, equipeId, nouveauStatut, origine, collectesOrdonnees);
    }
}
