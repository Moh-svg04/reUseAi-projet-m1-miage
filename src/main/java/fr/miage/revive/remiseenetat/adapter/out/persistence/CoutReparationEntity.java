package fr.miage.revive.remiseenetat.adapter.out.persistence;

import jakarta.persistence.*;

@Entity
@Table(name = "cout_reparation")
public class CoutReparationEntity {

    @Id
    @Column(name = "lot_id")
    Long lotId;

    @Column(name = "cout_euros", nullable = false)
    int coutEuros;

    protected CoutReparationEntity() {}

    public CoutReparationEntity(Long lotId, int coutEuros) {
        this.lotId = lotId;
        this.coutEuros = coutEuros;
    }
}
