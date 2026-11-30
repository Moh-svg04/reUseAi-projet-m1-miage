package fr.miage.revive.prevision.domain.algo;

import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import java.time.LocalDate;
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
        // TODO F01 (étudiant) — LE CŒUR DE TA FEATURE :
        //  1. construire XᵀX (matrice NB_VARIABLES × NB_VARIABLES) et Xᵀy (vecteur NB_VARIABLES)
        //     SANS construire X entièrement : pour chaque semaine i, x = variables(i, serie.lundi(i)),
        //     puis XᵀX[j][k] += x[j]*x[k]  et  Xᵀy[j] += x[j]*serie.quantite(i)
        //  2. β = SystemeLineaire.resoudre(XᵀX, Xᵀy)
        //  3. si SystemeSingulierException : ajouter LAMBDA_RIDGE à chaque XᵀX[j][j] et résoudre à nouveau
        throw new UnsupportedOperationException("TODO F01 : RegressionLineaire.coefficients");
    }

    @Override
    public List<Double> prevoir(SerieHebdomadaire historique, int horizon) {
        // TODO F01 (étudiant) :
        //  0. vérifier horizon >= 1 (Verifications.exiger)
        //  1. β = coefficients(historique)
        //  2. pour h = 0 … horizon-1 : la semaine prévue a l'indice t = historique.taille() + h
        //     et commence le lundi historique.lundi(t) ; prévision = Σ β[j] * variables(t, lundi)[j]
        //  3. ramener à 0 toute prévision négative (une demande n'est jamais négative)
        throw new UnsupportedOperationException("TODO F01 : RegressionLineaire.prevoir");
    }

    @Override
    public MethodePrevision methode() {
        return MethodePrevision.REGRESSION;
    }
}
