package fr.miage.revive.optimisationtournee.domain.algo;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;

/**
 * Heuristique de construction « plus proche voisin » (décision 3 de la fiche).
 * <p>
 * <b>Cœur de l'algorithme de F06 : à écrire par Camilia.</b> Les tests {@code PlusProcheVoisinTest} disent quand
 * c'est terminé.
 * <p>
 * Principe : on part du dépôt (point 0). On va à la collecte non encore visitée la plus proche, puis à la plus
 * proche de celle-ci, et ainsi de suite jusqu'à avoir visité toutes les collectes. En cas d'égalité de distance,
 * on prend la collecte de plus petit numéro (résultat toujours le même).
 */
public final class PlusProcheVoisin {

    private PlusProcheVoisin() {
    }

    /**
     * @param m les trajets : point 0 = dépôt, points 1 à n = collectes ({@code m.km(i, j)} = km de i vers j)
     * @return l'ordre de visite des collectes : un tableau de taille n qui contient chaque numéro de 1 à n une fois
     */
    public static int[] construire(MatriceTrajets m) {
        // DONE BY (Camilia) : écrire le plus proche voisin.
        int n=m.nombreCollectes();
        int[] ordre=new int[n];
        boolean[] visitee=new boolean[n+1];
        int actuel = 0;
        int meilleure;
        double distanceMin;
        int c;
        
        for(int k=0;k<n;k++){
            meilleure=-1;
            distanceMin=Double.MAX_VALUE;
                for(c=1;c<=n;c++){
                    if(!(visitee[c]) && m.km(actuel,c)<distanceMin){
                        meilleure=c;
                        distanceMin=m.km(actuel,c);
                    }
                }
            ordre[k]=meilleure;
            visitee[meilleure]=true;
            actuel=meilleure;
        }
        
        return ordre;
    }
}
