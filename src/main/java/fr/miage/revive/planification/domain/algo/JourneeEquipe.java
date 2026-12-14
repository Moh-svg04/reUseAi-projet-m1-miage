package fr.miage.revive.planification.domain.algo;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.Passage;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * Vérifie la journée d'une équipe pour un ordre de passage donné, et calcule les heures.
 * <p>
 * Pour un ordre fixé, les heures se déduisent toutes seules : on part du dépôt à l'heure de début de l'équipe,
 * on arrive à la collecte, on attend l'ouverture du créneau si on est en avance, on fait le service, on repart.
 * La journée est impossible si un service finit après la fermeture de son créneau, ou si le retour au dépôt
 * arrive après la fin des horaires de l'équipe. Complexité : O(k) pour k collectes.
 */
public final class JourneeEquipe {

    private JourneeEquipe() {
    }

    /** Heures calculées d'une journée possible, en minutes depuis minuit. */
    public record Horaires(int[] arrivees, int[] debuts, int[] fins, int trajetMin) {

        /** Transforme les heures en passages de l'équipe, dans l'ordre (1, 2, 3…). */
        public List<Passage> passages(EquipeDisponible equipe, List<CollecteAPlanifier> ordre) {
            List<Passage> passages = new ArrayList<>(ordre.size());
            for (int i = 0; i < ordre.size(); i++) {
                passages.add(new Passage(ordre.get(i).id(), equipe.id(), i + 1,
                        heure(arrivees[i]), heure(debuts[i]), heure(fins[i])));
            }
            return passages;
        }

        private static LocalTime heure(int minutes) {
            return LocalTime.ofSecondOfDay(minutes * 60L);
        }
    }

    /** @return les heures si la journée est possible, vide sinon */
    public static Optional<Horaires> calculer(EquipeDisponible equipe, List<CollecteAPlanifier> ordre, TempsTrajet trajet) {
        int k = ordre.size();
        int[] arrivees = new int[k];
        int[] debuts = new int[k];
        int[] fins = new int[k];
        int heure = equipe.debutMin();
        int trajetTotal = 0;
        Coordonnees position = equipe.depot();
        for (int i = 0; i < k; i++) {
            CollecteAPlanifier collecte = ordre.get(i);
            int aller = trajet.minutes(position, collecte.position());
            arrivees[i] = heure + aller;
            debuts[i] = Math.max(arrivees[i], collecte.ouvertureMin()); // on attend l'ouverture du créneau
            fins[i] = debuts[i] + collecte.dureeServiceMin();
            if (fins[i] > collecte.fermetureMin()) {
                return Optional.empty(); // le service déborde du créneau du donateur
            }
            trajetTotal += aller;
            heure = fins[i];
            position = collecte.position();
        }
        if (k > 0) {
            int retour = trajet.minutes(position, equipe.depot());
            if (heure + retour > equipe.finMin()) {
                return Optional.empty(); // retour au dépôt après la fin des horaires
            }
            trajetTotal += retour;
        }
        return Optional.of(new Horaires(arrivees, debuts, fins, trajetTotal));
    }

    /** Raccourci : vrai si la journée est possible. */
    public static boolean possible(EquipeDisponible equipe, List<CollecteAPlanifier> ordre, TempsTrajet trajet) {
        return calculer(equipe, ordre, trajet).isPresent();
    }
}
