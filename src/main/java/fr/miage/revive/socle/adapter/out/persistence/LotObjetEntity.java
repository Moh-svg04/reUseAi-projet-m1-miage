package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.EtatObjet;
import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutLot;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "lot_objet")
public class LotObjetEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "reference", nullable = false)
    String reference;
    @Column(name = "collecte_id", nullable = false)
    Long collecteId;
    @Column(name = "categorie_id", nullable = false)
    Long categorieId;
    @Column(name = "titre", nullable = false)
    String titre;
    @Column(name = "description")
    String description;
    @Column(name = "etat", nullable = false)
    String etat;
    @Column(name = "quantite", nullable = false)
    Integer quantite;
    @Column(name = "poids_kg", nullable = false)
    Double poidsKg;
    @Column(name = "volume_m3", nullable = false)
    Double volumeM3;
    @Column(name = "valeur_estimee_euros", nullable = false)
    Integer valeurEstimeeEuros;
    @Column(name = "statut", nullable = false)
    String statut;

    protected LotObjetEntity() {
        // requis par JPA
    }

    static LotObjetEntity depuis(LotObjet l) {
        LotObjetEntity e = new LotObjetEntity();
        e.id = l.id();
        e.reference = l.reference();
        e.collecteId = l.collecteId();
        e.categorieId = l.categorieId();
        e.titre = l.titre();
        e.description = l.description();
        e.etat = l.etat().name();
        e.quantite = l.quantite();
        e.poidsKg = l.poidsKg();
        e.volumeM3 = l.volumeM3();
        e.valeurEstimeeEuros = l.valeurEstimeeEuros();
        e.statut = l.statut().name();
        return e;
    }

    LotObjet versDomaine() {
        return new LotObjet(id, reference, collecteId, categorieId, titre, description, EtatObjet.valueOf(etat),
                quantite, poidsKg, volumeM3, valeurEstimeeEuros, StatutLot.valueOf(statut));
    }
}
