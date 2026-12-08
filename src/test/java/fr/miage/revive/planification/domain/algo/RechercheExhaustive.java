package fr.miage.revive.planification.domain.algo;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * Référence pour les tests : essaie TOUTES les répartitions (chaque collecte à une équipe ou non planifiée)
 * et, pour chaque équipe, TOUS les ordres de passage. Exponentiel : réservé aux tout petits cas (n ≤ 6).
 * Rend le meilleur score : nombre de collectes placées, puis trajet total le plus petit.
 */
final class RechercheExhaustive {

    record Score(int placees, int trajet) {
    }

    private RechercheExhaustive() {
    }

    static Score meilleurScore(List<CollecteAPlanifier> collectes, List<EquipeDisponible> equipes, TempsTrajet trajet) {
        int n = collectes.size();
        int choix = equipes.size() + 1; // une équipe, ou « non planifiée » (dernier choix)
        Score meilleur = new Score(0, 0);
        int[] affectation = new int[n];
        long total = (long) Math.pow(choix, n);
        for (long code = 0; code < total; code++) {
            long reste = code;
            for (int i = 0; i < n; i++) {
                affectation[i] = (int) (reste % choix);
                reste /= choix;
            }
            Optional<Score> score = evaluer(collectes, equipes, trajet, affectation);
            if (score.isPresent() && meilleurQue(score.get(), meilleur)) {
                meilleur = score.get();
            }
        }
        return meilleur;
    }

    private static Optional<Score> evaluer(List<CollecteAPlanifier> collectes, List<EquipeDisponible> equipes,
            TempsTrajet trajet, int[] affectation) {
        int placees = 0;
        int trajetTotal = 0;
        for (int e = 0; e < equipes.size(); e++) {
            List<CollecteAPlanifier> siennes = new ArrayList<>();
            for (int i = 0; i < collectes.size(); i++) {
                if (affectation[i] == e) {
                    siennes.add(collectes.get(i));
                }
            }
            Optional<Integer> meilleurOrdre = meilleurOrdre(equipes.get(e), siennes, trajet);
            if (meilleurOrdre.isEmpty()) {
                return Optional.empty();
            }
            placees += siennes.size();
            trajetTotal += meilleurOrdre.get();
        }
        return Optional.of(new Score(placees, trajetTotal));
    }

    /** Plus petit trajet parmi les ordres possibles, vide si aucun ordre n'est possible. */
    private static Optional<Integer> meilleurOrdre(EquipeDisponible equipe, List<CollecteAPlanifier> siennes, TempsTrajet trajet) {
        Optional<Integer> meilleur = Optional.empty();
        for (List<CollecteAPlanifier> ordre : permutations(siennes)) {
            Optional<JourneeEquipe.Horaires> horaires = JourneeEquipe.calculer(equipe, ordre, trajet);
            if (horaires.isPresent() && (meilleur.isEmpty() || horaires.get().trajetMin() < meilleur.get())) {
                meilleur = Optional.of(horaires.get().trajetMin());
            }
        }
        return meilleur;
    }

    private static List<List<CollecteAPlanifier>> permutations(List<CollecteAPlanifier> elements) {
        if (elements.isEmpty()) {
            return List.of(List.of());
        }
        List<List<CollecteAPlanifier>> resultat = new ArrayList<>();
        for (int i = 0; i < elements.size(); i++) {
            List<CollecteAPlanifier> reste = new ArrayList<>(elements);
            CollecteAPlanifier premier = reste.remove(i);
            for (List<CollecteAPlanifier> suite : permutations(reste)) {
                List<CollecteAPlanifier> ordre = new ArrayList<>();
                ordre.add(premier);
                ordre.addAll(suite);
                resultat.add(ordre);
            }
        }
        return resultat;
    }

    static boolean meilleurQue(Score a, Score b) {
        return a.placees() > b.placees() || a.placees() == b.placees() && a.trajet() < b.trajet();
    }
}
