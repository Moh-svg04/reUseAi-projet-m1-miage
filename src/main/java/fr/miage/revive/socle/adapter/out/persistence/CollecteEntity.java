package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Creneau;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import jakarta.persistence.Column;
import jakarta.persistence.Embedded;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDate;
import java.time.LocalTime;

@Entity
@Table(name = "collecte")
public class CollecteEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "reference", nullable = false)
    String reference;
    @Column(name = "campagne_id", nullable = false)
    Long campagneId;
    @Embedded
    AdresseEmbarquee adresse;
    @Column(name = "date_collecte", nullable = false)
    LocalDate dateCollecte;
    @Column(name = "creneau_debut", nullable = false)
    LocalTime creneauDebut;
    @Column(name = "creneau_fin", nullable = false)
    LocalTime creneauFin;
    @Column(name = "duree_service_min", nullable = false)
    Integer dureeServiceMin;
    @Column(name = "cout_estime_euros", nullable = false)
    Integer coutEstimeEuros;
    @Column(name = "statut", nullable = false)
    String statut;

    protected CollecteEntity() {
        // requis par JPA
    }

    static CollecteEntity depuis(Collecte c) {
        CollecteEntity e = new CollecteEntity();
        e.id = c.id();
        e.reference = c.reference();
        e.campagneId = c.campagneId();
        e.adresse = AdresseEmbarquee.depuis(c.adresse());
        e.dateCollecte = c.dateCollecte();
        e.creneauDebut = c.creneau().debut();
        e.creneauFin = c.creneau().fin();
        e.dureeServiceMin = c.dureeServiceMin();
        e.coutEstimeEuros = c.coutEstimeEuros();
        e.statut = c.statut().name();
        return e;
    }

    Collecte versDomaine() {
        return new Collecte(id, reference, campagneId, adresse.versDomaine(), dateCollecte,
                new Creneau(creneauDebut, creneauFin), dureeServiceMin, coutEstimeEuros, StatutCollecte.valueOf(statut));
    }
}
