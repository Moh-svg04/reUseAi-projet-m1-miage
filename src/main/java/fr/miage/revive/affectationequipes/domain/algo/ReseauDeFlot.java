package fr.miage.revive.affectationequipes.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Deque;
import java.util.List;

/**
 * Réseau de flot avec capacités et coûts, et calcul d'un FLOT DE COÛT MINIMUM par plus courts chemins successifs.
 * <p>
 * Chaque arc u → v est stocké avec son arc INVERSE v → u (capacité 0, coût opposé) : faire passer du flot sur
 * l'inverse revient à « annuler » une décision prise plus tôt. C'est ce qui permet au flot de corriger ses choix,
 * contrairement à une méthode gloutonne.
 *
 * <h2>Algorithme (plus courts chemins successifs)</h2>
 * <ol>
 *   <li>Chercher, dans le réseau résiduel (arcs qui ont encore de la capacité), le chemin le MOINS CHER de la
 *       source au puits. Les arcs inverses ont des coûts négatifs : on utilise donc Bellman-Ford (file de nœuds
 *       à mettre à jour), qui accepte les coûts négatifs, et non Dijkstra.</li>
 *   <li>S'il n'existe pas, c'est fini. Sinon, faire passer autant de flot que possible sur ce chemin
 *       (la plus petite capacité restante du chemin), et recommencer.</li>
 * </ol>
 * Comme on augmente toujours par le chemin le moins cher, le flot obtenu est de coût minimum pour sa valeur.
 *
 * <h2>Complexité</h2>
 * Chaque augmentation fait passer au moins une unité de flot : au plus F augmentations (F = flot total),
 * chacune coûtant un Bellman-Ford en O(V × E). Total : <b>O(F × V × E)</b>.
 */
public final class ReseauDeFlot {

    private static final double EPSILON = 1e-9;

    private final int nombreNoeuds;
    private final List<List<Integer>> sortants = new ArrayList<>();
    private final List<Integer> destination = new ArrayList<>();
    private final List<Integer> capacite = new ArrayList<>();
    private final List<Double> cout = new ArrayList<>();
    private final List<Integer> flot = new ArrayList<>();

    /** Résultat du calcul : flot total, coût total, nombre d'augmentations. */
    public record Solution(int flot, double cout, int augmentations) {
    }

    public ReseauDeFlot(int nombreNoeuds) {
        exiger(nombreNoeuds >= 2, "un réseau de flot a au moins une source et un puits");
        this.nombreNoeuds = nombreNoeuds;
        for (int i = 0; i < nombreNoeuds; i++) {
            sortants.add(new ArrayList<>());
        }
    }

    /** Ajoute l'arc u → v (et son inverse) ; renvoie l'identifiant de l'arc pour lire son flot ensuite. */
    public int ajouterArc(int u, int v, int capaciteArc, double coutArc) {
        exiger(u >= 0 && u < nombreNoeuds && v >= 0 && v < nombreNoeuds && u != v, "arc invalide");
        exiger(capaciteArc >= 0, "la capacité d'un arc est positive");
        exiger(Double.isFinite(coutArc), "le coût d'un arc doit être fini");
        int id = destination.size();
        ajouter(u, v, capaciteArc, coutArc);
        ajouter(v, u, 0, -coutArc);
        return id;
    }

    private void ajouter(int u, int v, int capaciteArc, double coutArc) {
        sortants.get(u).add(destination.size());
        destination.add(v);
        capacite.add(capaciteArc);
        cout.add(coutArc);
        flot.add(0);
    }

    /** Flot qui passe sur l'arc (renvoyé par {@link #ajouterArc}). */
    public int flot(int arc) {
        return flot.get(arc);
    }

    private int residuel(int arc) {
        return capacite.get(arc) - flot.get(arc);
    }

    /** Fait passer jusqu'à {@code flotMaximum} unités de la source au puits, au coût minimum. */
    public Solution flotDeCoutMinimum(int source, int puits, int flotMaximum) {
        exiger(source != puits, "la source et le puits doivent être différents");
        int total = 0;
        double coutTotal = 0;
        int augmentations = 0;
        while (total < flotMaximum) {
            int[] arcArrivee = plusCourtCheminResiduel(source, puits);
            if (arcArrivee == null) {
                break; // plus aucun chemin : le flot est maximal
            }
            int quantite = flotMaximum - total;
            for (int v = puits; v != source; v = destination.get(arcArrivee[v] ^ 1)) {
                quantite = Math.min(quantite, residuel(arcArrivee[v]));
            }
            for (int v = puits; v != source; v = destination.get(arcArrivee[v] ^ 1)) {
                int arc = arcArrivee[v];
                flot.set(arc, flot.get(arc) + quantite);
                flot.set(arc ^ 1, flot.get(arc ^ 1) - quantite); // l'inverse reçoit le flot opposé
                coutTotal += quantite * cout.get(arc);
            }
            total += quantite;
            augmentations++;
        }
        return new Solution(total, coutTotal, augmentations);
    }

    /**
     * Bellman-Ford « avec file » : on ne revisite que les nœuds dont la distance vient de baisser.
     * Renvoie, pour chaque nœud, l'arc par lequel on y arrive au moindre coût (null si le puits est inatteignable).
     * Il n'y a jamais de cycle de coût négatif : on part d'un flot nul et chaque augmentation suit un plus court chemin.
     */
    private int[] plusCourtCheminResiduel(int source, int puits) {
        double[] distance = new double[nombreNoeuds];
        Arrays.fill(distance, Double.POSITIVE_INFINITY);
        int[] arcArrivee = new int[nombreNoeuds];
        Arrays.fill(arcArrivee, -1);
        boolean[] dansLaFile = new boolean[nombreNoeuds];
        Deque<Integer> file = new ArrayDeque<>();
        distance[source] = 0;
        file.add(source);
        dansLaFile[source] = true;
        while (!file.isEmpty()) {
            int u = file.poll();
            dansLaFile[u] = false;
            for (int arc : sortants.get(u)) {
                if (residuel(arc) <= 0) {
                    continue;
                }
                int v = destination.get(arc);
                double candidat = distance[u] + cout.get(arc);
                if (candidat < distance[v] - EPSILON) {
                    distance[v] = candidat;
                    arcArrivee[v] = arc;
                    if (!dansLaFile[v]) {
                        file.add(v);
                        dansLaFile[v] = true;
                    }
                }
            }
        }
        return distance[puits] == Double.POSITIVE_INFINITY ? null : arcArrivee;
    }
}
