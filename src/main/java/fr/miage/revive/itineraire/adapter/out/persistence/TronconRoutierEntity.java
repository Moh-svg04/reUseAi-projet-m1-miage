package fr.miage.revive.itineraire.adapter.out.persistence;

import fr.miage.revive.itineraire.domain.model.Troncon;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** Tronçon orienté entre deux carrefours. Clés étrangères stockées en Long, comme dans le socle (pas de relation JPA). */
@Entity
@Table(name = "troncon_routier")
public class TronconRoutierEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "noeud_origine_id", nullable = false)
    Long noeudOrigineId;
    @Column(name = "noeud_destination_id", nullable = false)
    Long noeudDestinationId;
    @Column(name = "longueur_m", nullable = false)
    Double longueurM;
    @Column(name = "duree_s", nullable = false)
    Double dureeS;
    @Column(name = "type_voie", nullable = false)
    String typeVoie;
    @Column(name = "nom_voie")
    String nomVoie;

    protected TronconRoutierEntity() {
        // requis par JPA
    }

    Troncon versDomaine() {
        return new Troncon(noeudOrigineId, noeudDestinationId, longueurM, dureeS);
    }
}
