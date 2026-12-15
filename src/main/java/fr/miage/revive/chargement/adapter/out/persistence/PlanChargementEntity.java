package fr.miage.revive.chargement.adapter.out.persistence;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "plan_chargement")
public class PlanChargementEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;

    @Column(name = "date_creation", nullable = false)
    LocalDateTime dateCreation;

    @OneToMany(mappedBy = "plan",
        cascade = CascadeType.ALL,
        orphanRemoval = true)
    @OrderBy("id ASC")
    List<LigneChargementEntity> lignes = new ArrayList<>();

    protected PlanChargementEntity() {}
}
