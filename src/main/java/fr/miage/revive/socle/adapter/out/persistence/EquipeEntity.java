package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.Equipe;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "equipe")
public class EquipeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "reference", nullable = false)
    String reference;
    @Column(name = "nom", nullable = false)
    String nom;
    @Column(name = "effectif", nullable = false)
    Integer effectif;
    @Column(name = "disponible", nullable = false)
    Boolean disponible;
    @Column(name = "depot_id", nullable = false)
    Long depotId;

    protected EquipeEntity() {
        // requis par JPA
    }

    static EquipeEntity depuis(Equipe eq) {
        EquipeEntity e = new EquipeEntity();
        e.id = eq.id();
        e.reference = eq.reference();
        e.nom = eq.nom();
        e.effectif = eq.effectif();
        e.disponible = eq.disponible();
        e.depotId = eq.depotId();
        return e;
    }

    Equipe versDomaine() {
        return new Equipe(id, reference, nom, effectif, disponible, depotId);
    }
}
