package fr.miage.revive.itineraire.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.util.ArrayList;
import java.util.List;

/**
 * Chemin trouvé dans le graphe : la suite des nœuds traversés, du départ à l'arrivée inclus,
 * avec sa longueur et sa durée totales (calculées toutes les deux, quel que soit le critère minimisé).
 */
public record Chemin(List<Long> noeuds, double longueurM, double dureeS) {

    public Chemin {
        obligatoire(noeuds, "les nœuds du chemin");
        exiger(!noeuds.isEmpty(), "un chemin contient au moins son nœud de départ");
        exiger(longueurM >= 0 && dureeS >= 0, "la longueur et la durée d'un chemin sont positives");
        noeuds = List.copyOf(noeuds);
    }

    /** Construit le chemin à partir des tronçons parcourus, dans l'ordre. Sans tronçon : départ = arrivée. */
    public static Chemin depuisTroncons(long depart, List<Troncon> troncons) {
        List<Long> suite = new ArrayList<>();
        suite.add(depart);
        double longueur = 0;
        double duree = 0;
        for (Troncon troncon : troncons) {
            exiger(troncon.origine() == suite.get(suite.size() - 1), "les tronçons d'un chemin doivent se suivre");
            suite.add(troncon.destination());
            longueur += troncon.longueurM();
            duree += troncon.dureeS();
        }
        return new Chemin(suite, longueur, duree);
    }

    public long depart() {
        return noeuds.get(0);
    }

    public long arrivee() {
        return noeuds.get(noeuds.size() - 1);
    }

    /** Nombre de tronçons parcourus. */
    public int nombreTroncons() {
        return noeuds.size() - 1;
    }
}
