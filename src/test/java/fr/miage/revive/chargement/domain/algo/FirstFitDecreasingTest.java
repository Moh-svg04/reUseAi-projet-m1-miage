package fr.miage.revive.chargement.domain.algo;

import fr.miage.revive.socle.domain.model.*;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class FirstFitDecreasingTest {

    private final FirstFitDecreasing algo =
            new FirstFitDecreasing();

    private LotObjet lot(long id, double poids, double volume) {
        return new LotObjet(
                id, "LOT-" + id, 1L, 1L,
                "Objet " + id, "Description",
                EtatObjet.values()[0],
                1, poids, volume, 10,
                StatutLot.values()[0]);
    }

    private Vehicule vehicule(long id, double poids,
                              double volume, boolean disponible) {
        return new Vehicule(
                id, "V-" + id, "Vehicule " + id,
                "AA-000-" + id,
                new Capacite(poids, volume),
                100, disponible, 1L);
    }

    @Test
    void respecteLaCapaciteEnPoids() {
        var plan = algo.calculer(
                List.of(lot(1, 60, 1), lot(2, 50, 1)),
                List.of(vehicule(1, 100, 10, true)));

        assertThat(plan.lotsNonAffectes()).hasSize(1);
        assertThat(plan.nombreVehiculesUtilises()).isEqualTo(1);
    }

    @Test
    void respecteLaCapaciteEnVolume() {
        var plan = algo.calculer(
                List.of(lot(1, 10, 4), lot(2, 10, 3)),
                List.of(vehicule(1, 100, 5, true)));

        assertThat(plan.lotsNonAffectes()).hasSize(1);
    }

    @Test
    void trieLesLotsParPoidsDecroissant() {
        var plan = algo.calculer(
                List.of(lot(1, 20, 1), lot(2, 80, 1)),
                List.of(vehicule(1, 100, 10, true)));

        assertThat(plan.lignes().getFirst().lotId())
                .isEqualTo(2L);
        assertThat(plan.lotsNonAffectes()).isEmpty();
    }

    @Test
    void exclutLesVehiculesIndisponibles() {
        var plan = algo.calculer(
                List.of(lot(1, 10, 1)),
                List.of(vehicule(1, 100, 10, false)));

        assertThat(plan.lotsNonAffectes()).hasSize(1);
        assertThat(plan.nombreVehiculesUtilises()).isZero();
    }

    @Test
    void repartitLesLotsEntrePlusieursVehicules() {
        var plan = algo.calculer(
                List.of(lot(1, 60, 1), lot(2, 50, 1)),
                List.of(
                    vehicule(1, 100, 10, true),
                    vehicule(2, 100, 10, true)));

        assertThat(plan.nombreVehiculesUtilises()).isEqualTo(2);
        assertThat(plan.lotsNonAffectes()).isEmpty();
        assertThat(plan.lignes()).hasSize(2);
    }

    @Test
    void gereUneListeDeLotsVide() {
        var plan = algo.calculer(
                List.of(),
                List.of(vehicule(1, 100, 10, true)));

        assertThat(plan.lignes()).isEmpty();
        assertThat(plan.nombreVehiculesUtilises()).isZero();
    }
}
