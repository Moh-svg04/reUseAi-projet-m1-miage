package fr.miage.revive.planification.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.time.LocalTime;

/**
 * Une collecte placée : l'équipe qui la fait, sa place dans la journée de l'équipe (1, 2, 3…) et les heures.
 * {@code arrivee} peut être avant {@code debut} : l'équipe est en avance et attend l'ouverture du créneau.
 */
public record Passage(Long collecteId, Long equipeId, int ordre, LocalTime arrivee, LocalTime debut, LocalTime fin) {

    public Passage {
        obligatoire(collecteId, "la collecte");
        obligatoire(equipeId, "l'équipe");
        obligatoire(arrivee, "l'heure d'arrivée");
        obligatoire(debut, "l'heure de début");
        obligatoire(fin, "l'heure de fin");
        exiger(ordre >= 1, "l'ordre de passage commence à 1");
        exiger(!debut.isBefore(arrivee), "le service ne peut pas commencer avant l'arrivée");
        exiger(fin.isAfter(debut), "le service doit durer");
    }
}
