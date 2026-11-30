package fr.miage.revive.prevision.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

import fr.miage.revive.prevision.domain.exception.SystemeSingulierException;

/**
 * Résolution d'un système linéaire A·x = b par ÉLIMINATION DE GAUSS AVEC PIVOT PARTIEL.
 * C'est le cœur numérique de la régression : on l'appelle avec A = XᵀX et b = Xᵀy.
 */
public final class SystemeLineaire {

    /** En dessous de cette valeur absolue, un pivot est considéré comme nul. */
    public static final double EPSILON = 1e-12;

    private SystemeLineaire() {
    }

    public static double[] resoudre(double[][] a, double[] b) {
        exiger(a != null && b != null, "la matrice A et le second membre b ne doivent pas être nuls");
        int n = b.length;
        exiger(n > 0, "la dimension du système doit être strictement positive");
        exiger(a.length == n, "la matrice A doit avoir " + n + " lignes");
        for (int i = 0; i < n; i++) {
            exiger(a[i] != null && a[i].length == n, "la matrice A doit être carrée (" + n + "x" + n + ")");
        }

        // 1. Copie défensive de A et b pour ne pas modifier les tableaux reçus
        double[][] m = new double[n][];
        for (int i = 0; i < n; i++) {
            m[i] = a[i].clone();
        }
        double[] rhs = b.clone();

        // 2. Descente avec pivot partiel
        for (int k = 0; k < n; k++) {
            int pivotLigne = k;
            double maxAbs = Math.abs(m[k][k]);
            for (int p = k + 1; p < n; p++) {
                double candidat = Math.abs(m[p][k]);
                if (candidat > maxAbs) {
                    maxAbs = candidat;
                    pivotLigne = p;
                }
            }

            if (maxAbs < EPSILON) {
                throw new SystemeSingulierException("Système singulier : pivot nul à la colonne " + k);
            }

            if (pivotLigne != k) {
                double[] tempLigne = m[k];
                m[k] = m[pivotLigne];
                m[pivotLigne] = tempLigne;

                double tempRhs = rhs[k];
                rhs[k] = rhs[pivotLigne];
                rhs[pivotLigne] = tempRhs;
            }

            for (int i = k + 1; i < n; i++) {
                double facteur = m[i][k] / m[k][k];
                m[i][k] = 0.0;
                for (int j = k + 1; j < n; j++) {
                    m[i][j] -= facteur * m[k][j];
                }
                rhs[i] -= facteur * rhs[k];
            }
        }

        // 3. Remontée sur matrice triangulaire supérieure
        double[] x = new double[n];
        for (int i = n - 1; i >= 0; i--) {
            double somme = rhs[i];
            for (int j = i + 1; j < n; j++) {
                somme -= m[i][j] * x[j];
            }
            if (Math.abs(m[i][i]) < EPSILON) {
                throw new SystemeSingulierException("Système singulier lors de la remontée à la ligne " + i);
            }
            x[i] = somme / m[i][i];
        }

        return x;
    }
}