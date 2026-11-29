package fr.miage.revive.socle.adapter.out.persistence;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "etape_tournee")
public class EtapeTourneeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "tournee_id", nullable = false)
    Long tourneeId;
    @Column(name = "ordre", nullable = false)
    Integer ordre;
    @Column(name = "collecte_id", nullable = false)
    Long collecteId;

    protected EtapeTourneeEntity() {
        // requis par JPA
    }

    EtapeTourneeEntity(Long tourneeId, Integer ordre, Long collecteId) {
        this.tourneeId = tourneeId;
        this.ordre = ordre;
        this.collecteId = collecteId;
    }
}
