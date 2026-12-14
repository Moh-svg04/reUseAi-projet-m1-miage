package fr.miage.revive.optimisationtournee.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.util.List;

/**
 * Ce que produit l'optimiseur : le meilleur ordre (indices des collectes 1 à n dans la matrice),
 * les kilomètres des trois ordres comparés et la durée de conduite du meilleur.
 */
public record ResultatOptimisation(List<Integer> ordreOptimise, double kmOrdreSaisi, double kmSaisiDeuxOpt,
        double kmVoisinDeuxOpt, MethodeDepart methodeGagnante, double minutesConduite) {

    /** Tolérance des comparaisons de kilomètres (arrondis des nombres à virgule). */
    public static final double TOLERANCE_KM = 1e-9;

    public ResultatOptimisation {
        ordreOptimise = List.copyOf(obligatoire(ordreOptimise, "l'ordre optimisé"));
        obligatoire(methodeGagnante, "la méthode gagnante");
        exiger(kmOrdreSaisi >= 0 && kmSaisiDeuxOpt >= 0 && kmVoisinDeuxOpt >= 0, "les kilomètres sont positifs");
        exiger(kmSaisiDeuxOpt <= kmOrdreSaisi + TOLERANCE_KM, "2-opt ne doit jamais allonger la tournée saisie");
        exiger(minutesConduite >= 0, "la durée de conduite est positive");
    }

    /** Kilomètres de la tournée retenue : le meilleur des deux ordres améliorés par 2-opt. */
    public double kmApres() {
        return Math.min(kmSaisiDeuxOpt, kmVoisinDeuxOpt);
    }
}
