package fr.miage.revive.planification.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

import fr.miage.revive.socle.domain.model.Coordonnees;
import java.time.LocalTime;

/** Une équipe qui peut travailler ce jour-là : elle part de son dépôt et doit y être revenue avant la fin de ses horaires. */
public record EquipeDisponible(Long id, String reference, Coordonnees depot, LocalTime debut, LocalTime fin) {

    public EquipeDisponible {
        obligatoire(id, "l'identifiant de l'équipe");
        reference = texteObligatoire(reference, "la référence de l'équipe");
        obligatoire(depot, "la position du dépôt");
        obligatoire(debut, "le début des horaires");
        obligatoire(fin, "la fin des horaires");
        exiger(fin.isAfter(debut), "la fin des horaires doit être après leur début");
    }

    public int debutMin() {
        return debut.toSecondOfDay() / 60;
    }

    public int finMin() {
        return fin.toSecondOfDay() / 60;
    }
}
