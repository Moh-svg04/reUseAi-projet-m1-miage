package fr.miage.revive.planification.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

/**
 * La méthode simple, celle qu'on applique à la main : on prend les collectes dans l'ordre d'ouverture de leur
 * créneau (à égalité, par référence) et on place chacune à la fin de la journée de la première équipe qui peut
 * la prendre. Sert de point de comparaison à la recherche, et de première solution pour son élagage.
 * <p>
 * Complexité : O(n log n) pour le tri, puis pour chaque collecte jusqu'à e équipes vérifiées en O(n), soit O(n² · e).
 */
public final class PlanificateurGlouton implements Planificateur {

    static final Comparator<CollecteAPlanifier> ORDRE_GLOUTON =
            Comparator.comparingInt(CollecteAPlanifier::ouvertureMin).thenComparing(CollecteAPlanifier::reference);

    private final TempsTrajet trajet;

    public PlanificateurGlouton(TempsTrajet trajet) {
        this.trajet = obligatoire(trajet, "le temps de trajet");
    }

    @Override
    public ResultatPlanification planifier(List<CollecteAPlanifier> collectes, List<EquipeDisponible> equipes) {
        List<EquipeDisponible> equipesTriees = equipes.stream().sorted(Assemblage.EQUIPES_PAR_ID).toList();
        return Assemblage.resultat(equipesTriees, sequences(collectes, equipesTriees), collectes, trajet, true, 1);
    }

    /** Ordre de passage de chaque équipe ({@code equipes} déjà triées par identifiant). */
    List<List<CollecteAPlanifier>> sequences(List<CollecteAPlanifier> collectes, List<EquipeDisponible> equipes) {
        List<List<CollecteAPlanifier>> sequences = new ArrayList<>();
        equipes.forEach(e -> sequences.add(new ArrayList<>()));
        for (CollecteAPlanifier collecte : collectes.stream().sorted(ORDRE_GLOUTON).toList()) {
            for (int i = 0; i < equipes.size(); i++) {
                List<CollecteAPlanifier> essai = new ArrayList<>(sequences.get(i));
                essai.add(collecte);
                if (JourneeEquipe.possible(equipes.get(i), essai, trajet)) {
                    sequences.set(i, essai);
                    break;
                }
            }
        }
        return sequences;
    }
}
