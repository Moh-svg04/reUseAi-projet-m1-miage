package fr.miage.revive.appariement.adapter.out.persistence;

import fr.miage.revive.appariement.domain.model.Affectation;
import fr.miage.revive.appariement.domain.model.Appariement;
import fr.miage.revive.appariement.domain.model.StatutAppariement;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDateTime;
import java.util.List;

/** En-tête d'un plan ; ses affectations et ses lots non attribués sont dans leurs propres tables. */
@Entity
@Table(name = "appariement")
public class AppariementEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "date_calcul", nullable = false)
    LocalDateTime dateCalcul;
    @Column(name = "statut", nullable = false)
    String statut;
    @Column(name = "cout_total", nullable = false)
    Double coutTotal;

    protected AppariementEntity() {
        // requis par JPA
    }

    static AppariementEntity depuis(Appariement appariement) {
        AppariementEntity e = new AppariementEntity();
        e.id = appariement.id();
        e.dateCalcul = appariement.dateCalcul();
        e.statut = appariement.statut().name();
        e.coutTotal = appariement.coutTotal();
        return e;
    }

    Appariement versDomaine(List<Affectation> affectations, List<Long> lotsNonAttribues) {
        return new Appariement(id, dateCalcul, StatutAppariement.valueOf(statut), affectations, lotsNonAttribues);
    }
}
