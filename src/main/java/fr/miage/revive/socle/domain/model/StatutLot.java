package fr.miage.revive.socle.domain.model;

/** Cycle de vie d'un lot : à collecter → en stock → affecté à un besoin → redistribué (ou écarté). */
public enum StatutLot {
    A_COLLECTER, EN_STOCK, AFFECTE, REDISTRIBUE, ECARTE
}
