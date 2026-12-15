package fr.miage.revive.chargement.domain.model;

public record LigneChargement(
        Long lotId,
        Long vehiculeId,
        double poidsKg,
        double volumeM3) {

    public LigneChargement {
        if (lotId == null) {
            throw new IllegalArgumentException("Le lot est obligatoire");
        }
        if (!Double.isFinite(poidsKg) || poidsKg <= 0
                || !Double.isFinite(volumeM3) || volumeM3 <= 0) {
            throw new IllegalArgumentException("Poids ou volume invalide");
        }
    }

    public boolean estAffectee() {
        return vehiculeId != null;
    }
}
