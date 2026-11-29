package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDate;

@Entity
@Table(name = "besoin")
public class BesoinEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "association_id", nullable = false)
    Long associationId;
    @Column(name = "categorie_id", nullable = false)
    Long categorieId;
    @Column(name = "quantite", nullable = false)
    Integer quantite;
    @Column(name = "priorite", nullable = false)
    Integer priorite;
    @Column(name = "date_besoin", nullable = false)
    LocalDate dateBesoin;
    @Column(name = "date_limite")
    LocalDate dateLimite;
    @Column(name = "statut", nullable = false)
    String statut;

    protected BesoinEntity() {
        // requis par JPA
    }

    static BesoinEntity depuis(Besoin b) {
        BesoinEntity e = new BesoinEntity();
        e.id = b.id();
        e.associationId = b.associationId();
        e.categorieId = b.categorieId();
        e.quantite = b.quantite();
        e.priorite = b.priorite();
        e.dateBesoin = b.dateBesoin();
        e.dateLimite = b.dateLimite();
        e.statut = b.statut().name();
        return e;
    }

    Besoin versDomaine() {
        return new Besoin(id, associationId, categorieId, quantite, priorite, dateBesoin, dateLimite, StatutBesoin.valueOf(statut));
    }
}
