package fr.miage.revive.planification.adapter.out.persistence;

import fr.miage.revive.planification.domain.model.Passage;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalTime;

/** Clés étrangères en Long (convention du socle : pas de relation JPA vers les tables du socle). */
@Entity
@Table(name = "passage_planifie")
public class PassagePlanifieEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "planification_id", nullable = false)
    Long planificationId;
    @Column(name = "collecte_id", nullable = false)
    Long collecteId;
    @Column(name = "equipe_id", nullable = false)
    Long equipeId;
    @Column(name = "ordre", nullable = false)
    Integer ordre;
    @Column(name = "heure_arrivee", nullable = false)
    LocalTime heureArrivee;
    @Column(name = "heure_debut", nullable = false)
    LocalTime heureDebut;
    @Column(name = "heure_fin", nullable = false)
    LocalTime heureFin;

    protected PassagePlanifieEntity() {
        // requis par JPA
    }

    PassagePlanifieEntity(Long planificationId, Passage passage) {
        this.planificationId = planificationId;
        this.collecteId = passage.collecteId();
        this.equipeId = passage.equipeId();
        this.ordre = passage.ordre();
        this.heureArrivee = passage.arrivee();
        this.heureDebut = passage.debut();
        this.heureFin = passage.fin();
    }

    Passage versDomaine() {
        return new Passage(collecteId, equipeId, ordre, heureArrivee, heureDebut, heureFin);
    }
}
