package fr.miage.revive.planification.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.util.List;

/**
 * Ce que rend un planificateur.
 *
 * @param trajetTotalMin  somme des trajets de toutes les équipes, retour au dépôt compris
 * @param complete        vrai si la recherche a exploré tout l'arbre (le résultat est alors le meilleur possible) ;
 *                        faux si elle s'est arrêtée à la limite de temps (le glouton est toujours « complet »)
 * @param noeudsExplores  nombre de choix essayés par la recherche (1 pour le glouton), pour comparer les méthodes
 */
public record ResultatPlanification(List<Passage> passages, List<CollecteNonPlanifiee> nonPlanifiees,
        int trajetTotalMin, boolean complete, long noeudsExplores) {

    public ResultatPlanification {
        passages = List.copyOf(obligatoire(passages, "les passages"));
        nonPlanifiees = List.copyOf(obligatoire(nonPlanifiees, "les collectes non planifiées"));
        exiger(trajetTotalMin >= 0, "le temps de trajet ne peut pas être négatif");
    }

    public int nombrePlanifiees() {
        return passages.size();
    }
}
