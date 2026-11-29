package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.Zone;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "zone")
public class ZoneEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "code", nullable = false)
    String code;
    @Column(name = "nom", nullable = false)
    String nom;

    protected ZoneEntity() {
        // requis par JPA
    }

    Zone versDomaine() {
        return new Zone(id, code, nom);
    }
}
