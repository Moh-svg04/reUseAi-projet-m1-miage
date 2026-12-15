package fr.miage.revive.chargement.domain.model;

import fr.miage.revive.socle.domain.model.Vehicule;
import fr.miage.revive.socle.domain.model.LotObjet;

public final class ChargementVehicule {

    private final Vehicule vehicule;
    private double poidsUtilise;
    private double volumeUtilise;

    public ChargementVehicule(Vehicule vehicule) {
        if (vehicule == null || !vehicule.disponible()) {
            throw new IllegalArgumentException("Vehicule indisponible");
        }
        if (!Double.isFinite(vehicule.capacite().poidsKg())
                || !Double.isFinite(vehicule.capacite().volumeM3())) {
            throw new IllegalArgumentException("Capacite invalide");
        }
        this.vehicule = vehicule;
    }

    public boolean peutCharger(LotObjet lot) {
        return Double.isFinite(lot.poidsKg())
                && Double.isFinite(lot.volumeM3())
                && poidsUtilise + lot.poidsKg()
                    <= vehicule.capacite().poidsKg()
                && volumeUtilise + lot.volumeM3()
                    <= vehicule.capacite().volumeM3();
    }

    public void charger(LotObjet lot) {
        if (!peutCharger(lot)) {
            throw new IllegalArgumentException("Capacite depassee");
        }
        poidsUtilise += lot.poidsKg();
        volumeUtilise += lot.volumeM3();
    }

    public Long vehiculeId() {
        return vehicule.id();
    }

    public double tauxRemplissagePoids() {
        return 100 * (poidsUtilise / vehicule.capacite().poidsKg());
    }

    public double tauxRemplissageVolume() {
        return 100 * (volumeUtilise / vehicule.capacite().volumeM3());
    }
}
