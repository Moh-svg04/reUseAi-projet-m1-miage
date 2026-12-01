package fr.miage.revive.itineraire.domain.model;

import java.util.Optional;

/**
 * Résultat d'une recherche de plus court chemin : le chemin s'il existe, et le nombre de nœuds explorés
 * (retirés de la file de priorité). Ce compteur sert à comparer Dijkstra et A* sur la même requête.
 */
public record ResultatRecherche(Optional<Chemin> chemin, int noeudsExplores) {

    public ResultatRecherche {
        chemin = chemin == null ? Optional.empty() : chemin;
    }

    public static ResultatRecherche trouve(Chemin chemin, int noeudsExplores) {
        return new ResultatRecherche(Optional.of(chemin), noeudsExplores);
    }

    public static ResultatRecherche introuvable(int noeudsExplores) {
        return new ResultatRecherche(Optional.empty(), noeudsExplores);
    }

    public boolean existe() {
        return chemin.isPresent();
    }
}
