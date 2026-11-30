package fr.miage.revive.appariement.domain.model;

/** Cycle de vie d'un plan d'appariement : proposé par le calcul, puis validé ou annulé par le responsable. */
public enum StatutAppariement {
    PROPOSE, VALIDE, ANNULE
}
