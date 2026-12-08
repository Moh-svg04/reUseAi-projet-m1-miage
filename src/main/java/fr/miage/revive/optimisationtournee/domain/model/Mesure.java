package fr.miage.revive.optimisationtournee.domain.model;

/** Comment les distances ont été mesurées (décision 2 : par la route si possible, sinon à vol d'oiseau). */
public enum Mesure {
    /** Tous les trajets viennent de F04 (réseau routier). */
    ROUTE,
    /** Aucun trajet routier : carte non chargée, tout est estimé à vol d'oiseau. */
    VOL_OISEAU,
    /** Carte chargée, mais au moins un trajet a dû être estimé à vol d'oiseau. */
    MIXTE
}
