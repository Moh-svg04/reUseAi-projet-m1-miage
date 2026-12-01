package fr.miage.revive.itineraire.domain.algo;

import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import fr.miage.revive.itineraire.domain.model.Noeud;

/**
 * Dijkstra avec file de priorité (tas binaire) : O((V + E) log V).
 * <p>
 * Amélioration par rapport à une version « tableau » (qui cherche à chaque tour le nœud non visité de plus petite
 * distance en parcourant TOUS les nœuds, soit O(V²)) : sur un réseau routier, E est de l'ordre de V,
 * donc on passe de O(V²) à O(V log V).
 */
public final class Dijkstra extends RechercheParFilePriorite {

    /** Aucune estimation du coût restant : on explore « en cercle » autour du départ. */
    @Override
    protected double heuristique(GrapheRoutier graphe, Noeud noeud, Noeud arrivee, Critere critere) {
        return 0;
    }
}
