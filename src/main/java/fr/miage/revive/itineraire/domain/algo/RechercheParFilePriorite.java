package fr.miage.revive.itineraire.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.itineraire.domain.model.Chemin;
import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import fr.miage.revive.itineraire.domain.model.Noeud;
import fr.miage.revive.itineraire.domain.model.ResultatRecherche;
import fr.miage.revive.itineraire.domain.model.Troncon;
import java.util.ArrayDeque;
import java.util.Comparator;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.PriorityQueue;
import java.util.Set;

/**
 * Squelette commun de Dijkstra et de A* (pattern Template Method) : les deux algorithmes sont identiques,
 * sauf la PRIORITÉ d'un nœud dans la file. Dijkstra trie par g(n), le coût déjà parcouru depuis le départ ;
 * A* trie par g(n) + h(n), où h(n) est une estimation par défaut du coût restant jusqu'à l'arrivée.
 * Avec h = 0, A* EST Dijkstra.
 *
 * <h2>Déroulé</h2>
 * <ol>
 *   <li>g(départ) = 0 ; on met le départ dans la file de priorité.</li>
 *   <li>Tant que la file n'est pas vide : on retire l'étiquette de plus petite priorité. Si son nœud est déjà
 *       DÉFINITIF, l'étiquette est périmée (le nœud a été atteint plus tard par un chemin moins cher) : on l'ignore.
 *       Sinon le nœud devient définitif : son g est le coût optimal.</li>
 *   <li>Si ce nœud est l'arrivée, on s'arrête et on reconstruit le chemin en remontant les prédécesseurs.</li>
 *   <li>Sinon on RELÂCHE chaque tronçon sortant u → v : si g(u) + poids(u → v) &lt; g(v), on met à jour g(v),
 *       on mémorise le tronçon par lequel on arrive en v, et on ajoute v dans la file avec sa nouvelle priorité.</li>
 *   <li>File vide sans avoir atteint l'arrivée : il n'existe aucun chemin.</li>
 * </ol>
 *
 * <h2>Complexité</h2>
 * Chaque tronçon est relâché au plus une fois (son nœud d'origine ne devient définitif qu'une fois) et peut ajouter
 * une étiquette dans la file : au plus E insertions et E retraits, chacun en O(log E) = O(log V) dans un tas binaire
 * ({@link PriorityQueue}). Total : <b>O((V + E) log V)</b> en temps, O(V + E) en mémoire.
 * On n'a pas besoin d'une opération « diminuer la priorité » : on réinsère le nœud et on ignore les étiquettes
 * périmées (« lazy deletion »), ce qui garde la même complexité.
 * <p>
 * Conditions de validité : poids positifs ou nuls (garanti par {@link Troncon}) ; pour A*, heuristique cohérente
 * (garanti par l'invariant « tronçon ≥ ligne droite » de {@link GrapheRoutier}).
 */
abstract class RechercheParFilePriorite implements PlusCourtChemin {

    /** Entrée de la file : un nœud, le coût g pour l'atteindre au moment de l'insertion, et sa priorité. */
    private record Etiquette(long noeud, double cout, double priorite) {
    }

    private static final Comparator<Etiquette> PAR_PRIORITE =
            Comparator.comparingDouble(Etiquette::priorite).thenComparingLong(Etiquette::noeud);

    /** Estimation par défaut du coût restant de {@code noeud} à {@code arrivee} ; jamais surestimée. */
    protected abstract double heuristique(GrapheRoutier graphe, Noeud noeud, Noeud arrivee, Critere critere);

    @Override
    public final ResultatRecherche rechercher(GrapheRoutier graphe, long depart, long arrivee, Critere critere) {
        obligatoire(graphe, "le graphe");
        obligatoire(critere, "le critère");
        graphe.noeud(depart); // lève RessourceIntrouvableException si absent
        Noeud cible = graphe.noeud(arrivee);

        Map<Long, Double> cout = new HashMap<>();            // g(n) : meilleur coût connu depuis le départ
        Map<Long, Troncon> arriveePar = new HashMap<>();     // dernier tronçon du meilleur chemin connu vers n
        Set<Long> definitifs = new HashSet<>();
        PriorityQueue<Etiquette> file = new PriorityQueue<>(PAR_PRIORITE);

        cout.put(depart, 0.0);
        file.add(new Etiquette(depart, 0.0, heuristique(graphe, graphe.noeud(depart), cible, critere)));
        int explores = 0;

        while (!file.isEmpty()) {
            Etiquette courante = file.poll();
            if (!definitifs.add(courante.noeud())) {
                continue; // étiquette périmée
            }
            explores++;
            if (courante.noeud() == arrivee) {
                return ResultatRecherche.trouve(reconstruire(depart, arrivee, arriveePar), explores);
            }
            for (Troncon troncon : graphe.sortants(courante.noeud())) {
                long voisin = troncon.destination();
                if (definitifs.contains(voisin)) {
                    continue;
                }
                double candidat = courante.cout() + critere.poids(troncon);
                if (candidat < cout.getOrDefault(voisin, Double.POSITIVE_INFINITY)) {
                    cout.put(voisin, candidat);
                    arriveePar.put(voisin, troncon);
                    file.add(new Etiquette(voisin, candidat,
                            candidat + heuristique(graphe, graphe.noeud(voisin), cible, critere)));
                }
            }
        }
        return ResultatRecherche.introuvable(explores);
    }

    /** Remonte les prédécesseurs depuis l'arrivée, puis remet les tronçons dans l'ordre du trajet. O(longueur du chemin). */
    private static Chemin reconstruire(long depart, long arrivee, Map<Long, Troncon> arriveePar) {
        Deque<Troncon> pile = new ArrayDeque<>();
        long courant = arrivee;
        while (courant != depart) {
            Troncon troncon = arriveePar.get(courant);
            pile.push(troncon);
            courant = troncon.origine();
        }
        return Chemin.depuisTroncons(depart, List.copyOf(pile));
    }
}
