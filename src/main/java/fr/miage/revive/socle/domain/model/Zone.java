package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

/** Découpage géographique utilisé pour les statistiques et les prévisions (F01). */
public record Zone(Long id, String code, String nom) {

    public Zone {
        code = texteObligatoire(code, "le code de zone");
        nom = texteObligatoire(nom, "le nom de zone");
    }
}
