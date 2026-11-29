package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.Campagne;
import fr.miage.revive.socle.domain.model.StatutCampagne;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDate;

@Entity
@Table(name = "campagne")
public class CampagneEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "reference", nullable = false)
    String reference;
    @Column(name = "nom", nullable = false)
    String nom;
    @Column(name = "date_debut", nullable = false)
    LocalDate dateDebut;
    @Column(name = "date_fin", nullable = false)
    LocalDate dateFin;
    // statut stocké en texte : la conversion vers l'énumération se fait ici, pas dans la BD
    @Column(name = "statut", nullable = false)
    String statut;

    protected CampagneEntity() {
        // requis par JPA
    }

    static CampagneEntity depuis(Campagne c) {
        CampagneEntity e = new CampagneEntity();
        e.id = c.id();
        e.reference = c.reference();
        e.nom = c.nom();
        e.dateDebut = c.dateDebut();
        e.dateFin = c.dateFin();
        e.statut = c.statut().name();
        return e;
    }

    Campagne versDomaine() {
        return new Campagne(id, reference, nom, dateDebut, dateFin, StatutCampagne.valueOf(statut));
    }
}
