package fr.miage.revive.appariement.domain.algo;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Algorithme hongrois, méthode « par étapes » de Munkres (choix de la fiche F02).
 * <p>
 * Auteurs : étape 1 ({@link #reduire}) écrite par Camilia ; étapes 2 à 6 et assemblage écrits par l'IA (Claude)
 * à sa demande, faute de temps — déclaré dans la PR et l'araignée.
 * <p>
 * Les étapes, comme à la main :
 * <ol>
 *   <li>Soustraire le minimum de chaque ligne, puis le minimum de chaque colonne.</li>
 *   <li>Marquer (« étoiler ») des zéros indépendants : au plus un par ligne et par colonne.</li>
 *   <li>Couvrir les colonnes qui contiennent un zéro étoilé. Si les n colonnes sont couvertes,
 *       les zéros étoilés donnent l'affectation : c'est fini.</li>
 *   <li>Sinon, trouver un zéro non couvert et le « primer ». S'il n'y a pas de zéro étoilé sur sa ligne,
 *       aller à l'étape 5 ; sinon couvrir cette ligne, découvrir la colonne du zéro étoilé et recommencer
 *       l'étape 4. S'il ne reste aucun zéro non couvert, aller à l'étape 6.</li>
 *   <li>Former la chaîne qui alterne zéro primé, zéro étoilé (même colonne), zéro primé (même ligne)…
 *       Échanger : les primés de la chaîne deviennent étoilés, les étoilés ne le sont plus.
 *       Effacer les primes, tout découvrir, retourner à l'étape 3.</li>
 *   <li>Prendre le plus petit nombre non couvert : l'ajouter aux lignes couvertes, le retirer des colonnes
 *       non couvertes. Retourner à l'étape 4.</li>
 * </ol>
 * Complexité : O(n⁴) dans cette version simple (n passages par l'étape 5 au plus, chacun pouvant demander
 * O(n) ajustements de l'étape 6, qui parcourent chacun le tableau en O(n²)).
 */
public final class AlgorithmeHongrois implements AlgorithmeAffectation {

    /** Tolérance pour décider qu'un {@code double} vaut zéro. */
    static final double EPSILON = 1e-9;

    private static final int AUCUNE = -1;

    @Override
    public int[] resoudre(double[][] couts) {
        int n = couts.length;
        double[][] m = copie(couts); // ne jamais modifier le tableau reçu
        boolean[][] etoile = new boolean[n][n];
        boolean[][] prime = new boolean[n][n];
        boolean[] ligneCouverte = new boolean[n];
        boolean[] colonneCouverte = new boolean[n];

        reduire(m);                                                              // étape 1
        etoilerZeros(m, etoile);                                                 // étape 2
        while (couvrirColonnesEtoilees(etoile, colonneCouverte) < n) {          // étape 3
            int[] zeroLibre = primerJusquAUnZeroLibre(m, etoile, prime, ligneCouverte, colonneCouverte); // 4 et 6
            echangerLaChaine(zeroLibre, etoile, prime);                          // étape 5
            effacerPrimesEtCouvertures(prime, ligneCouverte, colonneCouverte);
        }
        return colonneEtoileeDeChaqueLigne(etoile);
    }

    /** Étape 1 : soustraire le minimum de chaque ligne, puis de chaque colonne. */
    private static void reduire(double[][] m) {
        int n = m.length;
        // Lignes : pour chaque ligne i, trouver son minimum puis le retirer à chaque case
        for (int i = 0; i < n; i++) {
            double min = m[i][0];
            for (int j = 1; j < n; j++) {
                if (m[i][j] < min) { min = m[i][j]; }
            }
            for (int j = 0; j < n; j++) {
                m[i][j] -= min;
            }
        }
        // Colonnes : pour chaque colonne j, trouver son minimum puis le retirer à chaque case
        for (int j = 0; j < n; j++) {
            double min = m[0][j];
            for (int i = 1; i < n; i++) {
                if (m[i][j] < min) { min = m[i][j]; }
            }
            for (int i = 0; i < n; i++) {
                m[i][j] -= min;
            }
        }
    }

    /** Étape 2 : étoiler des zéros indépendants (au plus un par ligne et par colonne). */
    private static void etoilerZeros(double[][] m, boolean[][] etoile) {
        int n = m.length;
        boolean[] ligneAUneEtoile = new boolean[n];
        boolean[] colonneAUneEtoile = new boolean[n];
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (estZero(m[i][j]) && !ligneAUneEtoile[i] && !colonneAUneEtoile[j]) {
                    etoile[i][j] = true;
                    ligneAUneEtoile[i] = true;
                    colonneAUneEtoile[j] = true;
                }
            }
        }
    }

    /** Étape 3 : couvrir chaque colonne qui contient un zéro étoilé ; renvoie le nombre de colonnes couvertes. */
    private static int couvrirColonnesEtoilees(boolean[][] etoile, boolean[] colonneCouverte) {
        int couvertes = 0;
        for (int j = 0; j < etoile.length; j++) {
            colonneCouverte[j] = ligneEtoileeDeLaColonne(etoile, j) != AUCUNE;
            if (colonneCouverte[j]) {
                couvertes++;
            }
        }
        return couvertes;
    }

    /**
     * Étapes 4 et 6 : primer des zéros non couverts jusqu'à en trouver un sans étoile sur sa ligne.
     * Quand il n'y a plus de zéro non couvert, l'étape 6 en fait apparaître un nouveau.
     */
    private static int[] primerJusquAUnZeroLibre(double[][] m, boolean[][] etoile, boolean[][] prime,
            boolean[] ligneCouverte, boolean[] colonneCouverte) {
        while (true) {
            int[] zero = zeroNonCouvert(m, ligneCouverte, colonneCouverte);
            if (zero == null) {
                ajuster(m, ligneCouverte, colonneCouverte);                      // étape 6
                continue;
            }
            int ligne = zero[0];
            prime[ligne][zero[1]] = true;
            int colonneEtoilee = colonneMarqueeDeLaLigne(etoile, ligne);
            if (colonneEtoilee == AUCUNE) {
                return zero;                                                      // vers l'étape 5
            }
            ligneCouverte[ligne] = true;
            colonneCouverte[colonneEtoilee] = false;
        }
    }

    /**
     * Étape 5 : depuis le zéro primé libre, suivre la chaîne primé → étoilé (même colonne) → primé (même ligne)…
     * puis échanger : chaque primé de la chaîne devient étoilé, chaque étoilé ne l'est plus.
     * La chaîne commence et finit par un primé : on gagne une étoile.
     */
    private static void echangerLaChaine(int[] depart, boolean[][] etoile, boolean[][] prime) {
        List<int[]> chaine = new ArrayList<>();
        chaine.add(depart);
        int colonne = depart[1];
        int ligneEtoilee = ligneEtoileeDeLaColonne(etoile, colonne);
        while (ligneEtoilee != AUCUNE) {
            chaine.add(new int[] {ligneEtoilee, colonne});
            colonne = colonneMarqueeDeLaLigne(prime, ligneEtoilee);
            chaine.add(new int[] {ligneEtoilee, colonne});
            ligneEtoilee = ligneEtoileeDeLaColonne(etoile, colonne);
        }
        for (int[] zero : chaine) {
            etoile[zero[0]][zero[1]] = !etoile[zero[0]][zero[1]];
        }
    }

    /** Étape 6 : avec le plus petit nombre non couvert, faire apparaître au moins un nouveau zéro non couvert. */
    private static void ajuster(double[][] m, boolean[] ligneCouverte, boolean[] colonneCouverte) {
        int n = m.length;
        double min = Double.POSITIVE_INFINITY;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (!ligneCouverte[i] && !colonneCouverte[j] && m[i][j] < min) {
                    min = m[i][j];
                }
            }
        }
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (ligneCouverte[i]) {
                    m[i][j] += min;
                }
                if (!colonneCouverte[j]) {
                    m[i][j] -= min;
                }
            }
        }
    }

    private static int[] zeroNonCouvert(double[][] m, boolean[] ligneCouverte, boolean[] colonneCouverte) {
        for (int i = 0; i < m.length; i++) {
            for (int j = 0; j < m.length; j++) {
                if (!ligneCouverte[i] && !colonneCouverte[j] && estZero(m[i][j])) {
                    return new int[] {i, j};
                }
            }
        }
        return null;
    }

    private static int ligneEtoileeDeLaColonne(boolean[][] etoile, int colonne) {
        for (int i = 0; i < etoile.length; i++) {
            if (etoile[i][colonne]) {
                return i;
            }
        }
        return AUCUNE;
    }

    /** Colonne marquée sur une ligne (étoile ou prime, selon le tableau passé), ou AUCUNE. */
    private static int colonneMarqueeDeLaLigne(boolean[][] marques, int ligne) {
        for (int j = 0; j < marques.length; j++) {
            if (marques[ligne][j]) {
                return j;
            }
        }
        return AUCUNE;
    }

    private static int[] colonneEtoileeDeChaqueLigne(boolean[][] etoile) {
        int[] resultat = new int[etoile.length];
        for (int i = 0; i < etoile.length; i++) {
            resultat[i] = colonneMarqueeDeLaLigne(etoile, i);
        }
        return resultat;
    }

    private static void effacerPrimesEtCouvertures(boolean[][] prime, boolean[] ligneCouverte, boolean[] colonneCouverte) {
        for (boolean[] ligne : prime) {
            Arrays.fill(ligne, false);
        }
        Arrays.fill(ligneCouverte, false);
        Arrays.fill(colonneCouverte, false);
    }

    private static boolean estZero(double valeur) {
        return Math.abs(valeur) < EPSILON;
    }

    private static double[][] copie(double[][] couts) {
        double[][] m = new double[couts.length][];
        for (int i = 0; i < couts.length; i++) {
            m[i] = couts[i].clone();
        }
        return m;
    }
}
