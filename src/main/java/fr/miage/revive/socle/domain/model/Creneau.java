package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.time.Duration;
import java.time.LocalTime;

/** Plage horaire pendant laquelle le donateur est présent (utile à F08 et F11). */
public record Creneau(LocalTime debut, LocalTime fin) {

    public Creneau {
        obligatoire(debut, "le début du créneau");
        obligatoire(fin, "la fin du créneau");
        exiger(fin.isAfter(debut), "la fin du créneau doit être après son début");
    }

    public long dureeMinutes() {
        return Duration.between(debut, fin).toMinutes();
    }
}
