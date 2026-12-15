package fr.miage.revive.remiseenetat.domain.model;

public record LigneSelection(
        Long lotId,
        int coutEuros,
        int valeurEuros) {

    public LigneSelection {
        if (lotId == null || lotId <= 0
                || coutEuros < 0 || valeurEuros < 0) {
            throw new IllegalArgumentException("Ligne invalide");
        }
    }
}
