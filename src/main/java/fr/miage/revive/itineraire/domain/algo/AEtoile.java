package fr.miage.revive.itineraire.domain.algo;

import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import fr.miage.revive.itineraire.domain.model.Noeud;

/**
 * A* : Dijkstra guidé vers l'arrivée par une heuristique h(n). Même complexité dans le pire cas,
 * mais beaucoup moins de nœuds explorés en pratique (on explore « en direction » de l'arrivée).
 * <p>
 * Heuristique :
 * <ul>
 *   <li>critère DISTANCE : distance à vol d'oiseau de n à l'arrivée, en mètres ;</li>
 *   <li>critère DUREE : cette même distance divisée par la plus grande vitesse du réseau, en secondes.</li>
 * </ul>
 * Elle est ADMISSIBLE (elle ne surestime jamais : aucune route n'est plus courte que la ligne droite, et l'on
 * ne roule jamais plus vite que la vitesse maximale) et COHÉRENTE (h(u) ≤ poids(u → v) + h(v), par l'inégalité
 * triangulaire). Un nœud définitif a donc bien son coût optimal, et A* renvoie le même coût que Dijkstra.
 */
public final class AEtoile extends RechercheParFilePriorite {

    @Override
    protected double heuristique(GrapheRoutier graphe, Noeud noeud, Noeud arrivee, Critere critere) {
        double ligneDroiteM = noeud.position().distanceKm(arrivee.position()) * 1000;
        return switch (critere) {
            case DISTANCE -> ligneDroiteM;
            case DUREE -> graphe.vitesseMaxMs() > 0 ? ligneDroiteM / graphe.vitesseMaxMs() : 0;
        };
    }
}
