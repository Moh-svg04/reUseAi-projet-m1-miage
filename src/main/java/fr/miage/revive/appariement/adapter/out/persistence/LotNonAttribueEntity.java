package fr.miage.revive.appariement.adapter.out.persistence;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "lot_non_attribue")
public class LotNonAttribueEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "appariement_id", nullable = false)
    Long appariementId;
    @Column(name = "lot_id", nullable = false)
    Long lotId;

    protected LotNonAttribueEntity() {
        // requis par JPA
    }

    LotNonAttribueEntity(Long appariementId, Long lotId) {
        this.appariementId = appariementId;
        this.lotId = lotId;
    }
}
