package fr.miage.revive.appariement.adapter.out.persistence;

import fr.miage.revive.appariement.domain.model.Affectation;
import fr.miage.revive.appariement.domain.model.CoutAffectation;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** Clés étrangères en Long (convention du socle : pas de relation JPA vers les tables du socle). */
@Entity
@Table(name = "affectation")
public class AffectationEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "appariement_id", nullable = false)
    Long appariementId;
    @Column(name = "lot_id", nullable = false)
    Long lotId;
    @Column(name = "besoin_id", nullable = false)
    Long besoinId;
    @Column(name = "cout", nullable = false)
    Double cout;
    @Column(name = "critere_priorite", nullable = false)
    Double criterePriorite;
    @Column(name = "critere_distance", nullable = false)
    Double critereDistance;
    @Column(name = "critere_delai", nullable = false)
    Double critereDelai;
    @Column(name = "distance_km", nullable = false)
    Double distanceKm;

    protected AffectationEntity() {
        // requis par JPA
    }

    AffectationEntity(Long appariementId, Affectation affectation) {
        CoutAffectation c = affectation.cout();
        this.appariementId = appariementId;
        this.lotId = affectation.lotId();
        this.besoinId = affectation.besoinId();
        this.cout = c.total();
        this.criterePriorite = c.criterePriorite();
        this.critereDistance = c.critereDistance();
        this.critereDelai = c.critereDelai();
        this.distanceKm = c.distanceKm();
    }

    Affectation versDomaine() {
        return new Affectation(lotId, besoinId, new CoutAffectation(criterePriorite, critereDistance, critereDelai, distanceKm));
    }
}
