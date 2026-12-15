package fr.miage.revive.remiseenetat.adapter.out.persistence;

import jakarta.persistence.*;

@Entity
@Table(name = "ligne_selection_reparation")
public class LigneSelectionEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "selection_id", nullable = false)
    SelectionReparationEntity selection;

    @Column(name = "lot_id", nullable = false)
    Long lotId;

    @Column(name = "cout_euros", nullable = false)
    int coutEuros;

    @Column(name = "valeur_euros", nullable = false)
    int valeurEuros;

    protected LigneSelectionEntity() {}
}
