package fr.miage.revive.remiseenetat.domain.model;

public record CoutReparation(Long lotId, int coutEuros) {

    public CoutReparation {
        if (lotId == null || lotId <= 0) {
            throw new IllegalArgumentException("Lot invalide");
        }
        if (coutEuros < 0) {
            throw new IllegalArgumentException("Cout negatif");
        }
    }
}
