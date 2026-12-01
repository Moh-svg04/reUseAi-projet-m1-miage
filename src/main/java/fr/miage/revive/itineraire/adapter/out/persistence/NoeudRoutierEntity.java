package fr.miage.revive.itineraire.adapter.out.persistence;

import fr.miage.revive.itineraire.domain.model.Noeud;
import fr.miage.revive.socle.domain.model.Coordonnees;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** Carrefour du réseau routier. L'identifiant n'est pas généré : c'est celui du nœud OpenStreetMap. */
@Entity
@Table(name = "noeud_routier")
public class NoeudRoutierEntity {

    @Id
    Long id;
    @Column(name = "latitude", nullable = false)
    Double latitude;
    @Column(name = "longitude", nullable = false)
    Double longitude;

    protected NoeudRoutierEntity() {
        // requis par JPA
    }

    Noeud versDomaine() {
        return new Noeud(id, new Coordonnees(latitude, longitude));
    }
}
