package fr.miage.revive.planification.adapter.out.persistence;

import fr.miage.revive.planification.domain.model.HoraireEquipe;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalTime;

/** Une ligne par équipe : la clé primaire est l'identifiant de l'équipe du socle. */
@Entity
@Table(name = "horaire_equipe")
public class HoraireEquipeEntity {

    @Id
    @Column(name = "equipe_id")
    Long equipeId;
    @Column(name = "heure_debut", nullable = false)
    LocalTime heureDebut;
    @Column(name = "heure_fin", nullable = false)
    LocalTime heureFin;

    protected HoraireEquipeEntity() {
        // requis par JPA
    }

    HoraireEquipe versDomaine() {
        return new HoraireEquipe(heureDebut, heureFin);
    }
}
