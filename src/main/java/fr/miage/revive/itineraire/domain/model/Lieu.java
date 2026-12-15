package fr.miage.revive.itineraire.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

import fr.miage.revive.socle.domain.model.Coordonnees;

/**
 * Lieu que l'on peut relier : un dépôt, un point de collecte ou une association du socle,
 * désigné par sa référence métier (DEP-NORD, COL-001, ASSO-01…), unique tous types confondus.
 */
public record Lieu(String reference, String nom, TypeLieu type, Coordonnees position) {

    public enum TypeLieu { DEPOT, COLLECTE, ASSOCIATION }

    public Lieu {
        reference = texteObligatoire(reference, "la référence du lieu");
        nom = texteObligatoire(nom, "le nom du lieu");
        obligatoire(type, "le type du lieu");
        obligatoire(position, "la position du lieu");
    }
}
