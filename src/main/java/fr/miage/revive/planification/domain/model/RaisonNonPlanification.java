package fr.miage.revive.planification.domain.model;

/** Pourquoi une collecte n'a pas pu être placée (calculé en essayant la collecte seule). */
public enum RaisonNonPlanification {

    /** La durée de service dépasse la longueur du créneau du donateur. */
    CRENEAU_TROP_COURT("créneau trop court pour la durée de service"),
    /** Aucune équipe ne peut la faire, même avec une journée vide (horaires ou trajet depuis le dépôt). */
    HORS_HORAIRES_EQUIPES("hors des horaires des équipes"),
    /** Faisable seule, mais pas avec les autres collectes du planning. */
    CONFLIT("conflit avec d'autres collectes");

    private final String libelle;

    RaisonNonPlanification(String libelle) {
        this.libelle = libelle;
    }

    public String libelle() {
        return libelle;
    }
}
