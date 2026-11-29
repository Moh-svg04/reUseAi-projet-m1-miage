package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.StatutTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDate;
import java.util.List;

/** Les étapes sont dans {@link EtapeTourneeEntity} ; l'adaptateur les recharge et les réenregistre. */
@Entity
@Table(name = "tournee")
public class TourneeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "reference", nullable = false)
    String reference;
    @Column(name = "date_tournee", nullable = false)
    LocalDate dateTournee;
    @Column(name = "depot_id", nullable = false)
    Long depotId;
    @Column(name = "vehicule_id")
    Long vehiculeId;
    @Column(name = "equipe_id")
    Long equipeId;
    @Column(name = "statut", nullable = false)
    String statut;
    @Column(name = "origine", nullable = false)
    String origine;

    protected TourneeEntity() {
        // requis par JPA
    }

    static TourneeEntity depuis(Tournee t) {
        TourneeEntity e = new TourneeEntity();
        e.id = t.id();
        e.reference = t.reference();
        e.dateTournee = t.dateTournee();
        e.depotId = t.depotId();
        e.vehiculeId = t.vehiculeId();
        e.equipeId = t.equipeId();
        e.statut = t.statut().name();
        e.origine = t.origine();
        return e;
    }

    Tournee versDomaine(List<Long> collectesOrdonnees) {
        return new Tournee(id, reference, dateTournee, depotId, vehiculeId, equipeId, StatutTournee.valueOf(statut), origine,
                collectesOrdonnees);
    }
}
