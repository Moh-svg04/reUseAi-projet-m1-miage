package fr.miage.revive.prevision.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.time.LocalDate;

/** Quantité prévue pour la semaine commençant le lundi indiqué. Jamais négative. */
public record SemainePrevue(LocalDate lundi, double quantite) {

    public SemainePrevue {
        obligatoire(lundi, "le lundi");
        exiger(Double.isFinite(quantite) && quantite >= 0, "une quantité prévue est positive ou nulle");
    }
}
