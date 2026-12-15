package fr.miage.revive.itineraire.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * Graphe orienté pondéré du réseau routier, représenté par LISTES D'ADJACENCE (tronçons sortants de chaque nœud).
 * Les listes d'adjacence coûtent O(V + E) en mémoire, contre O(V²) pour une matrice : indispensable pour un réseau
 * routier, très creux (2 à 4 tronçons par carrefour).
 * <p>
 * Invariants vérifiés à la construction (le graphe est immuable ensuite) :
 * <ul>
 *   <li>chaque tronçon relie deux nœuds du graphe ;</li>
 *   <li>un tronçon n'est jamais plus court que la ligne droite entre ses extrémités (tolérance d'un mètre).
 *       C'est vrai pour une route réelle, et c'est ce qui rend l'heuristique de A* (distance à vol d'oiseau)
 *       ADMISSIBLE et COHÉRENTE : A* trouve alors le même coût optimal que Dijkstra.</li>
 * </ul>
 */
public final class GrapheRoutier {

    private static final double TOLERANCE_M = 1.0;

    private final Map<Long, Noeud> noeuds;
    private final Map<Long, List<Troncon>> sortants;
    private final int nombreTroncons;
    private final double vitesseMaxMs;

    public GrapheRoutier(Collection<Noeud> noeuds, Collection<Troncon> troncons) {
        obligatoire(noeuds, "les nœuds");
        obligatoire(troncons, "les tronçons");
        Map<Long, Noeud> index = new HashMap<>();
        for (Noeud noeud : noeuds) {
            exiger(index.put(noeud.id(), noeud) == null, "nœud en double : " + noeud.id());
        }
        Map<Long, List<Troncon>> adjacence = new HashMap<>();
        double vitesseMax = 0;
        for (Troncon troncon : troncons) {
            Noeud origine = index.get(troncon.origine());
            Noeud destination = index.get(troncon.destination());
            exiger(origine != null && destination != null,
                    "le tronçon " + troncon.origine() + " → " + troncon.destination() + " relie un nœud inconnu");
            double ligneDroiteM = origine.position().distanceKm(destination.position()) * 1000;
            exiger(troncon.longueurM() + TOLERANCE_M >= ligneDroiteM,
                    "le tronçon " + troncon.origine() + " → " + troncon.destination() + " est plus court que la ligne droite");
            adjacence.computeIfAbsent(troncon.origine(), cle -> new ArrayList<>()).add(troncon);
            vitesseMax = Math.max(vitesseMax, troncon.vitesseMs());
        }
        adjacence.replaceAll((cle, liste) -> List.copyOf(liste));
        this.noeuds = Map.copyOf(index);
        this.sortants = Map.copyOf(adjacence);
        this.nombreTroncons = troncons.size();
        this.vitesseMaxMs = vitesseMax;
    }

    public static GrapheRoutier vide() {
        return new GrapheRoutier(List.of(), List.of());
    }

    public boolean estVide() {
        return noeuds.isEmpty();
    }

    public int nombreNoeuds() {
        return noeuds.size();
    }

    public int nombreTroncons() {
        return nombreTroncons;
    }

    public boolean contient(long idNoeud) {
        return noeuds.containsKey(idNoeud);
    }

    /** @throws RessourceIntrouvableException si le nœud n'est pas dans le graphe */
    public Noeud noeud(long idNoeud) {
        Noeud noeud = noeuds.get(idNoeud);
        if (noeud == null) {
            throw new RessourceIntrouvableException("Nœud du réseau routier", idNoeud);
        }
        return noeud;
    }

    /** Tronçons qui partent du nœud (liste vide pour un cul-de-sac ou un nœud isolé). */
    public List<Troncon> sortants(long idNoeud) {
        return sortants.getOrDefault(idNoeud, List.of());
    }

    /** Plus grande vitesse du réseau (m/s) : sert à l'heuristique de A* pour le critère DUREE. */
    public double vitesseMaxMs() {
        return vitesseMaxMs;
    }

    /**
     * Nœud le plus proche d'un point (distance à vol d'oiseau), par parcours de tous les nœuds : O(V).
     * Sert à « raccrocher » un dépôt, une collecte ou une association au réseau, comme on raccroche
     * un lieu à la station de métro la plus proche. Vide si le graphe est vide.
     */
    public Optional<Noeud> noeudLePlusProche(Coordonnees point) {
        obligatoire(point, "le point");
        Noeud meilleur = null;
        double meilleureDistance = Double.POSITIVE_INFINITY;
        for (Noeud noeud : noeuds.values()) {
            double distance = noeud.position().distanceKm(point);
            if (distance < meilleureDistance || (distance == meilleureDistance && noeud.id() < meilleur.id())) {
                meilleur = noeud;
                meilleureDistance = distance;
            }
        }
        return Optional.ofNullable(meilleur);
    }
}
