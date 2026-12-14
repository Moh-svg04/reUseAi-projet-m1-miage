package fr.miage.revive.optimisationtournee.domain.algo;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;

/**
 * Amélioration 2-opt, variante « meilleure amélioration » (décision 4 de la fiche).
 * <p>
 * <b>Cœur de l'algorithme de F06 : à écrire par Camilia.</b> Les tests {@code DeuxOptTest} disent quand c'est
 * terminé (exemple du carré de la fiche : 19,4 km → 16 km, jamais pire, optimum local atteint…).
 * <p>
 * Principe : on répète des passes. À chaque passe, pour chaque paire de positions (i, j) avec i &lt; j,
 * on calcule la longueur du circuit obtenu en retournant le morceau {@code ordre[i..j]}. On retient l'échange
 * qui fait gagner le plus de kilomètres. S'il fait gagner quelque chose, on l'applique et on recommence une passe ;
 * sinon on s'arrête : c'est un optimum local.
 * <p>
 * Outil disponible : {@link LongueurCircuit#km(int[], MatriceTrajets)} donne la longueur d'un circuit,
 * départ et retour au dépôt compris. Attention : par la route, l'aller et le retour peuvent avoir des longueurs
 * différentes (sens uniques). Ne pas modifier le tableau reçu.
 */
public final class DeuxOpt {

    /** Un échange doit faire gagner au moins cette distance (arrondis des nombres à virgule). */
    static final double GAIN_MINIMAL_KM = 1e-9;

    private DeuxOpt() {
    }

    /**
     * @param ordre l'ordre de visite des collectes (numéros 1 à n, chacun une fois ; le dépôt est implicite)
     * @param m les trajets
     * @return un nouvel ordre, jamais plus long, sur lequel plus aucun retournement ne fait gagner de kilomètres
     */
    public static int[] ameliorer(int[] ordre, MatriceTrajets m) {
        // DONE BY (Camilia) : écrire 2-opt « meilleure amélioration ».

        int[] actuel = ordre.clone();
        int i,j,n=actuel.length;
        while(true){
            int[] meilleurOrdre=null;
            double meilleurGain=GAIN_MINIMAL_KM;
            double longueur=LongueurCircuit.km(actuel,m);
                        
            for(i=0;i<n-1;i++){               
                for(j=i+1;j<n;j++){
                    int[] candidat=retourner(actuel,i,j);
                    double gain=longueur-LongueurCircuit.km(candidat,m);
                    
                    if(gain>meilleurGain){
                        meilleurGain=gain;
                        meilleurOrdre=candidat;
                    }
                }
            }

            if(meilleurOrdre==null){
                break;
            }
            actuel=meilleurOrdre;       
        }
        return actuel;
    }

    /** Copie de {@code ordre} où le morceau des positions {@code i} à {@code j} (incluses) est retourné. */
    static int[] retourner(int[] ordre, int i, int j) {
        // DONE BY (Camilia) : écrire le retournement, par exemple [1, 2, 3, 4], i = 1, j = 2 → [1, 3, 2, 4].

        int[]copie=ordre.clone();
        for(int a=i;a<=j;a++){
            copie[a]=ordre[i+j-a];
        }        

        return copie;
    }
}
