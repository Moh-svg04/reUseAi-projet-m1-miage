package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.Capacite;
import fr.miage.revive.socle.domain.model.Vehicule;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "vehicule")
public class VehiculeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "reference", nullable = false)
    String reference;
    @Column(name = "nom", nullable = false)
    String nom;
    @Column(name = "immatriculation", nullable = false)
    String immatriculation;
    @Column(name = "capacite_poids_kg", nullable = false)
    Double capacitePoidsKg;
    @Column(name = "capacite_volume_m3", nullable = false)
    Double capaciteVolumeM3;
    @Column(name = "emission_co2_g_km", nullable = false)
    Integer emissionCo2GKm;
    @Column(name = "disponible", nullable = false)
    Boolean disponible;
    @Column(name = "depot_id", nullable = false)
    Long depotId;

    protected VehiculeEntity() {
        // requis par JPA
    }

    static VehiculeEntity depuis(Vehicule v) {
        VehiculeEntity e = new VehiculeEntity();
        e.id = v.id();
        e.reference = v.reference();
        e.nom = v.nom();
        e.immatriculation = v.immatriculation();
        e.capacitePoidsKg = v.capacite().poidsKg();
        e.capaciteVolumeM3 = v.capacite().volumeM3();
        e.emissionCo2GKm = v.emissionCo2GKm();
        e.disponible = v.disponible();
        e.depotId = v.depotId();
        return e;
    }

    Vehicule versDomaine() {
        return new Vehicule(id, reference, nom, immatriculation, new Capacite(capacitePoidsKg, capaciteVolumeM3),
                emissionCo2GKm, disponible, depotId);
    }
}
