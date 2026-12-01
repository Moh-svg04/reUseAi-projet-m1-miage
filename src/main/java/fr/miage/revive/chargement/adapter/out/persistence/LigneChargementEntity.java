package fr.miage.revive.chargement.adapter.out.persistence;

import jakarta.persistence.*;

@Entity
@Table(name = "ligne_chargement")
public class LigneChargementEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "plan_chargement_id")
    PlanChargementEntity plan;

    @Column(name = "lot_id", nullable = false)
    Long lotId;

    @Column(name = "vehicule_id")
    Long vehiculeId;

    @Column(name = "poids_kg", nullable = false)
    double poidsKg;

    @Column(name = "volume_m3", nullable = false)
    double volumeM3;

    protected LigneChargementEntity() {}
}
