package fr.miage.revive.prevision.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.util.List;

/**
 * Demande observée semaine par semaine pour une zone et une catégorie.
 * La semaine i (i = 0, 1, 2…) commence le lundi {@code premierLundi + i semaines} : les semaines sont consécutives,
 * une semaine sans besoin vaut 0.
 */
public record SerieHebdomadaire(Long zoneId, Long categorieId, LocalDate premierLundi, List<Double> quantites) {

    public SerieHebdomadaire {
        obligatoire(zoneId, "la zone");
        obligatoire(categorieId, "la catégorie");
        obligatoire(premierLundi, "le premier lundi");
        obligatoire(quantites, "les quantités");
        exiger(premierLundi.getDayOfWeek() == DayOfWeek.MONDAY, "une série commence un lundi");
        exiger(!quantites.isEmpty(), "une série contient au moins une semaine");
        exiger(quantites.stream().allMatch(q -> q != null && Double.isFinite(q) && q >= 0),
                "les quantités sont des nombres positifs ou nuls");
        quantites = List.copyOf(quantites);
    }

    /** Nombre de semaines de la série. */
    public int taille() {
        return quantites.size();
    }

    public double quantite(int semaine) {
        return quantites.get(semaine);
    }

    /** Lundi de la semaine d'indice {@code semaine} (peut dépasser la série : sert aux semaines futures). */
    public LocalDate lundi(int semaine) {
        return premierLundi.plusWeeks(semaine);
    }

    public LocalDate dernierLundi() {
        return lundi(taille() - 1);
    }

    /** Semaines d'indices [debut, fin[ : sert au découpage entraînement / test. */
    public SerieHebdomadaire sousSerie(int debut, int fin) {
        exiger(debut >= 0 && fin <= taille() && debut < fin, "bornes de sous-série invalides");
        return new SerieHebdomadaire(zoneId, categorieId, lundi(debut), quantites.subList(debut, fin));
    }

    /** Semaine dans l'année, de 1 à 52 : (jour de l'année - 1) / 7 + 1, plafonnée à 52. */
    public static int semaineDeLAnnee(LocalDate jour) {
        return Math.min((jour.getDayOfYear() - 1) / 7 + 1, 52);
    }
}
