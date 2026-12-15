package fr.miage.revive.appariement.domain.algo;

/**
 * Contrat d'un algorithme d'affectation de coût minimal (patron Strategy : l'algorithme hongrois en production,
 * une recherche exhaustive dans les tests pour vérifier qu'il trouve bien l'optimum).
 */
public interface AlgorithmeAffectation {

    /**
     * @param couts tableau carré n × n : {@code couts[i][j]} est le coût d'attribuer la ligne i à la colonne j
     * @return un tableau de taille n : {@code resultat[i]} est la colonne attribuée à la ligne i ;
     *         chaque colonne est utilisée exactement une fois, et la somme des coûts choisis est minimale
     */
    int[] resoudre(double[][] couts);
}
