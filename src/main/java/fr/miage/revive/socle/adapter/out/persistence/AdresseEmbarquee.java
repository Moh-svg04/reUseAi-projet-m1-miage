package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.Coordonnees;
import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

/** Colonnes d'adresse répétées dans depot, collecte et association (pas de table adresse séparée). */
@Embeddable
public class AdresseEmbarquee {

    @Column(name = "rue", nullable = false)
    String rue;
    @Column(name = "code_postal", nullable = false)
    String codePostal;
    @Column(name = "ville", nullable = false)
    String ville;
    @Column(name = "latitude", nullable = false)
    Double latitude;
    @Column(name = "longitude", nullable = false)
    Double longitude;
    @Column(name = "zone_id", nullable = false)
    Long zoneId;

    protected AdresseEmbarquee() {
        // requis par JPA
    }

    static AdresseEmbarquee depuis(Adresse adresse) {
        AdresseEmbarquee a = new AdresseEmbarquee();
        a.rue = adresse.rue();
        a.codePostal = adresse.codePostal();
        a.ville = adresse.ville();
        a.latitude = adresse.coordonnees().latitude();
        a.longitude = adresse.coordonnees().longitude();
        a.zoneId = adresse.zoneId();
        return a;
    }

    Adresse versDomaine() {
        return new Adresse(rue, codePostal, ville, new Coordonnees(latitude, longitude), zoneId);
    }
}
