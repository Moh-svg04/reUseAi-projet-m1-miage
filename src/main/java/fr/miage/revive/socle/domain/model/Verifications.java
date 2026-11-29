package fr.miage.revive.socle.domain.model;

import fr.miage.revive.socle.domain.exception.DonneeInvalideException;

/** Petites vérifications partagées par les constructeurs des objets du domaine (principe « fail fast »). */
public final class Verifications {

    private Verifications() {
    }

    public static void exiger(boolean condition, String message) {
        if (!condition) {
            throw new DonneeInvalideException(message);
        }
    }

    public static String texteObligatoire(String valeur, String champ) {
        exiger(valeur != null && !valeur.isBlank(), champ + " est obligatoire");
        return valeur.strip();
    }

    public static <T> T obligatoire(T valeur, String champ) {
        exiger(valeur != null, champ + " est obligatoire");
        return valeur;
    }

    /** Convertit un texte en valeur d'énumération, avec un message clair si la valeur est inconnue. */
    public static <E extends Enum<E>> E valeurParmi(Class<E> type, String valeur, String champ) {
        texteObligatoire(valeur, champ);
        try {
            return Enum.valueOf(type, valeur.strip().toUpperCase());
        } catch (IllegalArgumentException inconnue) {
            throw new DonneeInvalideException(champ + " inconnu : " + valeur);
        }
    }
}
