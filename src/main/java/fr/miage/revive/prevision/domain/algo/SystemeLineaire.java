package fr.miage.revive.prevision.domain.algo;

/**
 * Résolution d'un système linéaire A·x = b par ÉLIMINATION DE GAUSS AVEC PIVOT PARTIEL.
 * C'est le cœur numérique de la régression : on l'appelle avec A = XᵀX et b = Xᵀy.
 * <p>
 * Principe (à dérouler à la main sur l'exemple de la fiche : A = [[4,6],[6,14]], b = [52,88] → x = [10,2]) :
 * <ol>
 *   <li><b>Descente</b> : pour chaque colonne k = 0 … n-1,
 *     <ul>
 *       <li>choisir le PIVOT : la ligne p ≥ k où |A[p][k]| est le plus grand (pivot partiel : évite de diviser
 *           par un nombre nul ou minuscule, source d'erreurs d'arrondi) ;</li>
 *       <li>si |A[p][k]| < EPSILON : le système est singulier → lever SystemeSingulierException ;</li>
 *       <li>échanger les lignes k et p (dans A ET dans b) ;</li>
 *       <li>pour chaque ligne i > k : facteur = A[i][k] / A[k][k], puis ligne i ← ligne i − facteur × ligne k
 *           (dans A ET dans b). Après cette étape, A[i][k] vaut 0.</li>
 *     </ul></li>
 *   <li><b>Remontée</b> : A est triangulaire supérieure ; pour i = n-1 … 0,
 *       x[i] = (b[i] − Σ_{j>i} A[i][j]·x[j]) / A[i][i].</li>
 * </ol>
 * Complexité attendue : O(n³) pour la descente, O(n²) pour la remontée.
 * <p>
 * IMPORTANT : ne pas modifier les tableaux reçus (travailler sur des copies), l'appelant peut les réutiliser.
 */
public final class SystemeLineaire {

    /** En dessous de cette valeur absolue, un pivot est considéré comme nul. */
    public static final double EPSILON = 1e-12;

    private SystemeLineaire() {
    }

    /**
     * @param a matrice carrée n×n (non modifiée)
     * @param b second membre de taille n (non modifié)
     * @return la solution x de taille n
     * @throws fr.miage.revive.socle.domain.exception.DonneeInvalideException si a n'est pas carrée ou si les tailles diffèrent
     * @throws fr.miage.revive.prevision.domain.exception.SystemeSingulierException si le système n'a pas de solution unique
     */
    public static double[] resoudre(double[][] a, double[] b) {
        // TODO F01 (étudiant) :
        //  0. vérifier les dimensions (a carrée, b de même taille) avec Verifications.exiger
        //  1. copier a et b (indice : a[i].clone() pour chaque ligne, b.clone())
        //  2. descente avec pivot partiel (voir la javadoc)
        //  3. remontée
        throw new UnsupportedOperationException("TODO F01 : SystemeLineaire.resoudre");
    }
}
