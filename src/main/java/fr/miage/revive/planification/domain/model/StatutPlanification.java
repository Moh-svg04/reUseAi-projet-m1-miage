package fr.miage.revive.planification.domain.model;

/** Cycle de vie d'un planning : proposé par le calcul, puis validé ou annulé par le responsable. */
public enum StatutPlanification {
    PROPOSE, VALIDE, ANNULE
}
