package fr.miage.revive.planification.domain.algo;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import java.util.List;

/**
 * Place les collectes d'un jour dans les journées des équipes (patron Stratégie : recherche ou glouton).
 * Chaque collecte reçue apparaît une fois dans le résultat : placée, ou non planifiée avec une raison.
 */
public interface Planificateur {

    ResultatPlanification planifier(List<CollecteAPlanifier> collectes, List<EquipeDisponible> equipes);
}
