package fr.miage.revive.remiseenetat.adapter.out.persistence;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "selection_reparation")
public class SelectionReparationEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;

    @Column(name = "budget_euros", nullable = false)
    int budgetEuros;

    @Column(name = "date_creation", nullable = false)
    LocalDateTime dateCreation;

    @OneToMany(mappedBy = "selection",
        cascade = CascadeType.ALL,
        orphanRemoval = true)
    List<LigneSelectionEntity> lignes = new ArrayList<>();

    protected SelectionReparationEntity() {}
}
