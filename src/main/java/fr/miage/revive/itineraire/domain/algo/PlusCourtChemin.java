package fr.miage.revive.itineraire.domain.algo;

import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import fr.miage.revive.itineraire.domain.model.ResultatRecherche;

/**
 * Stratégie de recherche du plus court chemin entre deux nœuds (pattern Strategy) :
 * le service choisit Dijkstra ou A* sans connaître leur fonctionnement.
 */
public interface PlusCourtChemin {

    /**
     * @return le chemin de poids minimal selon le critère, ou un résultat « introuvable » si l'arrivée
     *         n'est pas atteignable depuis le départ (graphe orienté : sens uniques)
     * @throws fr.miage.revive.socle.domain.exception.RessourceIntrouvableException si un des deux nœuds
     *         n'existe pas dans le graphe
     */
    ResultatRecherche rechercher(GrapheRoutier graphe, long depart, long arrivee, Critere critere);
}
