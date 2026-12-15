package fr.miage.revive.planification.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.CollecteNonPlanifiee;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.Passage;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * Vérifie, indépendamment de l'algorithme, qu'un planning respecte toutes les règles de la fiche F08.
 * Les heures sont recalculées à partir de l'ordre de passage de chaque équipe.
 */
final class VerificationPlanning {

    private VerificationPlanning() {
    }

    static void respecteLesRegles(ResultatPlanification resultat, List<CollecteAPlanifier> collectes,
            List<EquipeDisponible> equipes, TempsTrajet trajet) {
        Map<Long, CollecteAPlanifier> parId = collectes.stream()
                .collect(Collectors.toMap(CollecteAPlanifier::id, Function.identity()));
        // 1. chaque collecte une seule fois : placée ou non planifiée
        Set<Long> vues = new HashSet<>();
        resultat.passages().forEach(p -> assertThat(vues.add(p.collecteId())).isTrue());
        resultat.nonPlanifiees().forEach(n -> assertThat(vues.add(n.collecteId())).isTrue());
        assertThat(vues).isEqualTo(parId.keySet());

        int trajetTotal = 0;
        for (EquipeDisponible equipe : equipes) {
            List<Passage> journee = resultat.passages().stream()
                    .filter(p -> p.equipeId().equals(equipe.id()))
                    .sorted(Comparator.comparingInt(Passage::ordre))
                    .toList();
            List<CollecteAPlanifier> ordre = new ArrayList<>();
            for (Passage passage : journee) {
                CollecteAPlanifier c = parId.get(passage.collecteId());
                ordre.add(c);
                // 2. dans le créneau du donateur, pour la durée de service
                assertThat(passage.debut().isBefore(c.creneauDebut())).isFalse();
                assertThat(passage.fin().isAfter(c.creneauFin())).isFalse();
                assertThat(passage.fin().toSecondOfDay() - passage.debut().toSecondOfDay())
                        .isEqualTo(c.dureeServiceMin() * 60);
            }
            // 3. une collecte à la fois, trajets et retour au dépôt dans les horaires
            if (!ordre.isEmpty()) {
                JourneeEquipe.Horaires horaires = JourneeEquipe.calculer(equipe, ordre, trajet).orElseThrow();
                assertThat(horaires.passages(equipe, ordre)).isEqualTo(journee);
                trajetTotal += horaires.trajetMin();
            }
        }
        assertThat(resultat.trajetTotalMin()).isEqualTo(trajetTotal);
        for (CollecteNonPlanifiee nonPlanifiee : resultat.nonPlanifiees()) {
            assertThat(nonPlanifiee.raison()).isNotNull();
        }
    }
}
