package fr.miage.revive.planification.domain.algo;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.CollecteNonPlanifiee;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.Passage;
import fr.miage.revive.planification.domain.model.RaisonNonPlanification;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** Outils communs aux deux planificateurs : ordre stable des données, raisons, construction du résultat. */
final class Assemblage {

    static final Comparator<CollecteAPlanifier> PAR_ID = Comparator.comparing(CollecteAPlanifier::id);
    static final Comparator<EquipeDisponible> EQUIPES_PAR_ID = Comparator.comparing(EquipeDisponible::id);

    private Assemblage() {
    }

    /**
     * Raison d'une collecte non placée, en l'essayant seule dans la journée vide de chaque équipe.
     * Complexité : O(e) pour e équipes.
     */
    static RaisonNonPlanification raison(CollecteAPlanifier collecte, List<EquipeDisponible> equipes, TempsTrajet trajet) {
        if (collecte.creneauTropCourt()) {
            return RaisonNonPlanification.CRENEAU_TROP_COURT;
        }
        boolean faisableSeule = equipes.stream().anyMatch(e -> JourneeEquipe.possible(e, List.of(collecte), trajet));
        return faisableSeule ? RaisonNonPlanification.CONFLIT : RaisonNonPlanification.HORS_HORAIRES_EQUIPES;
    }

    /**
     * Construit le résultat à partir de l'ordre de passage de chaque équipe.
     *
     * @param equipes    triées par identifiant
     * @param sequences  {@code sequences.get(i)} = ordre de passage de {@code equipes.get(i)} (journées toutes possibles)
     * @param collectes  toutes les collectes du jour : celles qui ne sont dans aucune séquence sont non planifiées
     */
    static ResultatPlanification resultat(List<EquipeDisponible> equipes, List<List<CollecteAPlanifier>> sequences,
            List<CollecteAPlanifier> collectes, TempsTrajet trajet, boolean complete, long noeuds) {
        List<Passage> passages = new ArrayList<>();
        Set<Long> placees = new HashSet<>();
        int trajetTotal = 0;
        for (int i = 0; i < equipes.size(); i++) {
            List<CollecteAPlanifier> ordre = sequences.get(i);
            if (ordre.isEmpty()) {
                continue;
            }
            JourneeEquipe.Horaires horaires = JourneeEquipe.calculer(equipes.get(i), ordre, trajet)
                    .orElseThrow(() -> new IllegalStateException("journée impossible dans un planning retenu"));
            passages.addAll(horaires.passages(equipes.get(i), ordre));
            trajetTotal += horaires.trajetMin();
            ordre.forEach(c -> placees.add(c.id()));
        }
        List<CollecteNonPlanifiee> nonPlanifiees = collectes.stream()
                .filter(c -> !placees.contains(c.id()))
                .sorted(PAR_ID)
                .map(c -> new CollecteNonPlanifiee(c.id(), raison(c, equipes, trajet)))
                .toList();
        return new ResultatPlanification(passages, nonPlanifiees, trajetTotal, complete, noeuds);
    }
}
