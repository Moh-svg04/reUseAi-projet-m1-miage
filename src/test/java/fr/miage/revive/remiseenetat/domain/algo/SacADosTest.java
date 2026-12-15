package fr.miage.revive.remiseenetat.domain.algo;

import fr.miage.revive.remiseenetat.domain.model.LigneSelection;
import org.junit.jupiter.api.Test;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class SacADosTest {

    private final SacADos algorithme = new SacADos();

    @Test
    void maximiseLaValeur() {
        var candidats = List.of(
            new LigneSelection(1L, 60, 150),
            new LigneSelection(2L, 40, 100),
            new LigneSelection(3L, 20, 60),
            new LigneSelection(4L, 80, 180)
        );

        var resultat = algorithme.optimiser(candidats, 100);

        assertThat(resultat)
            .extracting(LigneSelection::lotId)
            .containsExactlyInAnyOrder(1L, 2L);
    }

    @Test
    void respecteLeBudget() {
        var candidats = List.of(
            new LigneSelection(1L, 60, 100),
            new LigneSelection(2L, 70, 120)
        );

        var resultat = algorithme.optimiser(candidats, 80);

        assertThat(resultat.stream()
            .mapToInt(LigneSelection::coutEuros).sum())
            .isLessThanOrEqualTo(80);
    }

    @Test
    void budgetNul() {
        var candidats = List.of(
            new LigneSelection(1L, 20, 50)
        );

        assertThat(algorithme.optimiser(candidats, 0))
            .isEmpty();
    }

    @Test
    void aucunCandidat() {
        assertThat(algorithme.optimiser(List.of(), 100))
            .isEmpty();
    }

    @Test
    void accepteReparationGratuite() {
        var candidats = List.of(
            new LigneSelection(1L, 0, 50)
        );

        assertThat(algorithme.optimiser(candidats, 0))
            .hasSize(1);
    }

    @Test
    void neSelectionnePasDeuxFoisLeMemeLot() {
        var candidats = List.of(
            new LigneSelection(1L, 20, 50)
        );

        assertThat(algorithme.optimiser(candidats, 100))
            .hasSize(1);
    }
}
