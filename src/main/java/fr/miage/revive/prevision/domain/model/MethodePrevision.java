package fr.miage.revive.prevision.domain.model;

/** Méthode réellement utilisée pour une prévision (renvoyée à l'utilisateur pour qu'il sache à quoi se fier). */
public enum MethodePrevision {
    /** Régression linéaire (tendance + saisonnalité) : cas nominal. */
    REGRESSION,
    /** Moyenne mobile : historique trop court pour une régression fiable. */
    BASELINE,
    /** Zone sans historique : moyenne des prévisions des autres zones pour la même catégorie. */
    REPLI_AUTRES_ZONES
}
