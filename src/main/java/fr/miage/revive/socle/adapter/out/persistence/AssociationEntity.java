package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.Association;
import jakarta.persistence.Column;
import jakarta.persistence.Embedded;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "association")
public class AssociationEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "reference", nullable = false)
    String reference;
    @Column(name = "nom", nullable = false)
    String nom;
    @Embedded
    AdresseEmbarquee adresse;

    protected AssociationEntity() {
        // requis par JPA
    }

    static AssociationEntity depuis(Association a) {
        AssociationEntity e = new AssociationEntity();
        e.id = a.id();
        e.reference = a.reference();
        e.nom = a.nom();
        e.adresse = AdresseEmbarquee.depuis(a.adresse());
        return e;
    }

    Association versDomaine() {
        return new Association(id, reference, nom, adresse.versDomaine());
    }
}
