package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

/** Bénéficiaire des objets collectés. Ses besoins sont dans {@link Besoin}. */
public record Association(Long id, String reference, String nom, Adresse adresse) {

    public Association {
        reference = texteObligatoire(reference, "la référence de l'association");
        nom = texteObligatoire(nom, "le nom de l'association");
        obligatoire(adresse, "l'adresse de l'association");
    }
}
