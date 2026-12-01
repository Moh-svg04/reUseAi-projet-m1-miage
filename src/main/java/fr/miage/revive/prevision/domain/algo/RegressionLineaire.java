package fr.miage.revive.prevision.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

import fr.miage.revive.prevision.domain.exception.SystemeSingulierException;
import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/**
 * RÉGRESSION LINÉAIRE MULTIPLE PAR MOINDRES CARRÉS.
 * <p>
 * Modèle : demande(t) ≈ β0 + β1·t + β2·sin(2π·s/52) + β3·cos(2π·s/52)
 * où t est l'indice de la semaine dans la série (0, 1, 2…) et s la semaine dans l'année (1 à 52).
 * <p>
 * Entraînement : les β minimisent Σ (réel − prévu)² ; ce sont les solutions des ÉQUATIONS NORMALES
 * (XᵀX)·β = Xᵀy, où chaque ligne de X est {@link #variables(int, LocalDate)} pour une semaine de la série
 * et y le vecteur des quantités observées.
 * <p>
 * Si le système est singulier (moins de 4 semaines, variables colinéaires…), on ajoute LAMBDA_RIDGE sur la
 * diagonale de XᵀX (régression « ridge ») et on résout à nouveau : la solution existe alors toujours.
 * <p>
 * Complexité attendue : O(n·d²) pour construire XᵀX et Xᵀy (n semaines, d = 4 variables), O(d³) pour résoudre,
 * O(d) par semaine prévue.
 */
public class RegressionLineaire implements Previseur {

    /** Nombre de variables explicatives (colonnes de X). */
    public static final int NB_VARIABLES = 4;
    /** Régularisation ajoutée à la diagonale de XᵀX quand le système est singulier. */
    public static final double LAMBDA_RIDGE = 1e-6;

    /**
     * Ligne de la matrice X pour la semaine d'indice t commençant le lundi indiqué : [1, t, sin, cos].
     * Fournie (c'est la DÉFINITION du modèle, pas l'algorithme) : utilise-la partout pour rester cohérent.
     */
    public static double[] variables(int t, LocalDate lundi) {
        double angle = 2 * Math.PI * SerieHebdomadaire.semaineDeLAnnee(lundi) / 52.0;
        return new double[] {1.0, t, Math.sin(angle), Math.cos(angle)};
    }

    /**
     * Entraîne le modèle sur toute la série et renvoie les coefficients [β0, β1, β2, β3].
     */
    public double[] coefficients(SerieHebdomadaire serie) {
        exiger(serie != null, "la série historique ne doit pas être nulle");
        exiger(serie.taille() >= 1, "la série historique doit contenir au moins une semaine");

        double[][] xtx = new double[NB_VARIABLES][NB_VARIABLES];
        double[] xty = new double[NB_VARIABLES];

        int n = serie.taille();
        for (int i = 0; i < n; i++) {
            double[] x = variables(i, serie.lundi(i));
            double y = serie.quantite(i);
            for (int j = 0; j < NB_VARIABLES; j++) {
                xty[j] += x[j] * y;
                for (int k = 0; k < NB_VARIABLES; k++) {
                    xtx[j][k] += x[j] * x[k];
                }
            }
        }

        try {
            return SystemeLineaire.resoudre(xtx, xty);
        } catch (SystemeSingulierException ex) {
            for (int j = 0; j < NB_VARIABLES; j++) {
                xtx[j][j] += LAMBDA_RIDGE;
            }
            return SystemeLineaire.resoudre(xtx, xty);
        }
    }

    @Override
    public List<Double> prevoir(SerieHebdomadaire historique, int horizon) {
        exiger(horizon >= 1, "l'horizon doit valoir au moins 1");

        double[] beta = coefficients(historique);
        int taille = historique.taille();
        List<Double> predictions = new ArrayList<>(horizon);

        for (int h = 0; h < horizon; h++) {
            int t = taille + h;
            LocalDate lundi = historique.lundi(t);
            double[] x = variables(t, lundi);

            double estimation = 0.0;
            for (int j = 0; j < NB_VARIABLES; j++) {
                estimation += beta[j] * x[j];
            }
            predictions.add(Math.max(0.0, estimation));
        }

        return predictions;
    }

    @Override
    public MethodePrevision methode() {
        return MethodePrevision.REGRESSION;
    }
}