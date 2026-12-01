package fr.miage.revive.prevision.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.prevision.domain.model.Observation;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;

class ConstructionSeriesTest {

    private static final LocalDate LUNDI = LocalDate.of(2026, 11, 2);

    @Test
    void ramèneChaqueJourAuLundiDeSaSemaine() {
        assertThat(ConstructionSeries.lundiDe(LocalDate.of(2026, 11, 2))).isEqualTo(LUNDI);   // lundi
        assertThat(ConstructionSeries.lundiDe(LocalDate.of(2026, 11, 8))).isEqualTo(LUNDI);   // dimanche
        assertThat(ConstructionSeries.lundiDe(LocalDate.of(2026, 11, 9))).isEqualTo(LUNDI.plusWeeks(1));
    }

    @Test
    void additionneLesBesoinsDUneMemeSemaineEtCompleteLesSemainesVidesParZero() {
        List<Observation> observations = List.of(
                new Observation(1L, 7L, LUNDI.plusDays(1), 3),          // semaine 0
                new Observation(1L, 7L, LUNDI.plusDays(4), 2),          // semaine 0 : 3 + 2
                new Observation(1L, 7L, LUNDI.plusWeeks(2), 4));        // semaine 2 ; semaine 1 vide
        SerieHebdomadaire serie = ConstructionSeries.construire(observations, LUNDI.plusWeeks(3)).get(1L).get(7L);

        assertThat(serie.premierLundi()).isEqualTo(LUNDI);
        assertThat(serie.quantites()).containsExactly(5.0, 0.0, 4.0, 0.0);  // va jusqu'au dernier lundi commun
    }

    @Test
    void separeLesSeriesParZoneEtParCategorie() {
        List<Observation> observations = List.of(
                new Observation(1L, 7L, LUNDI, 1),
                new Observation(1L, 8L, LUNDI, 2),
                new Observation(2L, 7L, LUNDI, 3));
        Map<Long, Map<Long, SerieHebdomadaire>> series = ConstructionSeries.construire(observations, LUNDI);

        assertThat(series.keySet()).containsExactly(1L, 2L);
        assertThat(series.get(1L).keySet()).containsExactly(7L, 8L);
        assertThat(series.get(2L).get(7L).quantites()).containsExactly(3.0);
    }

    @Test
    void uneObservationPosterieureAuDernierLundiEstRefusee() {
        List<Observation> observations = List.of(new Observation(1L, 7L, LUNDI.plusWeeks(1), 1));
        assertThatThrownBy(() -> ConstructionSeries.construire(observations, LUNDI)).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void aucuneObservationDonneAucuneSerie() {
        assertThat(ConstructionSeries.construire(List.of(), LUNDI).isEmpty()).isTrue();
    }
}
