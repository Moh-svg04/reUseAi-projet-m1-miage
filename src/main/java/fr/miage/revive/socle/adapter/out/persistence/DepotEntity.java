package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.Depot;
import jakarta.persistence.Column;
import jakarta.persistence.Embedded;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "depot")
public class DepotEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "reference", nullable = false)
    String reference;
    @Column(name = "nom", nullable = false)
    String nom;
    @Embedded
    AdresseEmbarquee adresse;

    protected DepotEntity() {
        // requis par JPA
    }

    Depot versDomaine() {
        return new Depot(id, reference, nom, adresse.versDomaine());
    }
}
