package fr.miage.revive.prevision.domain.algo;

import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.function.IntToDoubleFunction;

/** Fabrique de séries pour les tests. */
final class Series {

    static final LocalDate DEBUT = LocalDate.of(2024, 11, 25); // un lundi

    private Series() {
    }

    static SerieHebdomadaire de(Double... quantites) {
        return new SerieHebdomadaire(1L, 1L, DEBUT, Arrays.asList(quantites));
    }

    /** Série de n semaines dont la semaine i vaut f(i). */
    static SerieHebdomadaire generee(int n, IntToDoubleFunction f) {
        List<Double> quantites = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            quantites.add(f.applyAsDouble(i));
        }
        return new SerieHebdomadaire(1L, 1L, DEBUT, quantites);
    }
}
