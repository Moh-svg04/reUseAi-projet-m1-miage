package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

/** Adresse postale géolocalisée, rattachée à une zone (utile à F01 et F03). */
public record Adresse(String rue, String codePostal, String ville, Coordonnees coordonnees, Long zoneId) {

    public Adresse {
        rue = texteObligatoire(rue, "la rue");
        codePostal = texteObligatoire(codePostal, "le code postal");
        ville = texteObligatoire(ville, "la ville");
        obligatoire(coordonnees, "les coordonnées");
        obligatoire(zoneId, "la zone");
    }
}
