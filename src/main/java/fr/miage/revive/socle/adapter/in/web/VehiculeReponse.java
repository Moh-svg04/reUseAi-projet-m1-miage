package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Vehicule;

public record VehiculeReponse(Long id, String reference, String nom, String immatriculation, double capacitePoidsKg,
        double capaciteVolumeM3, int emissionCo2GKm, boolean disponible, Long depotId) {

    static VehiculeReponse depuis(Vehicule v) {
        return new VehiculeReponse(v.id(), v.reference(), v.nom(), v.immatriculation(), v.capacite().poidsKg(),
                v.capacite().volumeM3(), v.emissionCo2GKm(), v.disponible(), v.depotId());
    }
}
