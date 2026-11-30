package fr.miage.revive.prevision.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.prevision.domain.model.Observation;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.time.temporal.TemporalAdjusters;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * Transforme une liste d'observations (des besoins) en séries hebdomadaires, une par (zone, catégorie).
 * <ul>
 *   <li>chaque observation est rattachée au LUNDI de sa semaine ; les quantités d'une même semaine sont additionnées ;</li>
 *   <li>une série commence à la première semaine observée pour sa (zone, catégorie)…</li>
 *   <li>… et se termine pour TOUTES les séries au même {@code dernierLundi} : ainsi toutes les prévisions portent
 *       sur les mêmes semaines futures ;</li>
 *   <li>une semaine sans observation vaut 0 (pas de besoin exprimé = demande nulle).</li>
 * </ul>
 * Complexité : O(m + Σ tailles des séries) pour m observations.
 */
public final class ConstructionSeries {

    private ConstructionSeries() {
    }

    /** Lundi de la semaine contenant ce jour. */
    public static LocalDate lundiDe(LocalDate jour) {
        return jour.with(TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY));
    }

    /**
     * @param dernierLundi dernière semaine de toutes les séries (en général : la semaine de la plus récente observation)
     * @return zone → (catégorie → série), triés par identifiant (résultat déterministe)
     */
    public static Map<Long, Map<Long, SerieHebdomadaire>> construire(List<Observation> observations, LocalDate dernierLundi) {
        obligatoire(observations, "les observations");
        obligatoire(dernierLundi, "le dernier lundi");
        exiger(dernierLundi.getDayOfWeek() == DayOfWeek.MONDAY, "le dernier lundi doit être un lundi");

        // 1. somme des quantités par (zone, catégorie, lundi)
        Map<Long, Map<Long, TreeMap<LocalDate, Double>>> sommes = new TreeMap<>();
        for (Observation o : observations) {
            LocalDate lundi = lundiDe(o.date());
            exiger(!lundi.isAfter(dernierLundi), "une observation est postérieure au dernier lundi");
            sommes.computeIfAbsent(o.zoneId(), z -> new TreeMap<>())
                    .computeIfAbsent(o.categorieId(), c -> new TreeMap<>())
                    .merge(lundi, (double) o.quantite(), Double::sum);
        }

        // 2. une série continue par (zone, catégorie), complétée par des 0
        Map<Long, Map<Long, SerieHebdomadaire>> series = new TreeMap<>();
        sommes.forEach((zoneId, parCategorie) -> parCategorie.forEach((categorieId, parLundi) -> {
            LocalDate premierLundi = parLundi.firstKey();
            int nbSemaines = (int) ChronoUnit.WEEKS.between(premierLundi, dernierLundi) + 1;
            List<Double> quantites = new ArrayList<>(nbSemaines);
            for (int i = 0; i < nbSemaines; i++) {
                quantites.add(parLundi.getOrDefault(premierLundi.plusWeeks(i), 0.0));
            }
            series.computeIfAbsent(zoneId, z -> new TreeMap<>())
                    .put(categorieId, new SerieHebdomadaire(zoneId, categorieId, premierLundi, quantites));
        }));
        return series;
    }
}
