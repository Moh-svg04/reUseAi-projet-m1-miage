package fr.miage.revive.optimisationtournee.adapter.out.persistence;

import fr.miage.revive.optimisationtournee.domain.model.Mesure;
import fr.miage.revive.optimisationtournee.domain.model.MethodeDepart;
import fr.miage.revive.optimisationtournee.domain.model.OptimisationTournee;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDateTime;

/** Clés étrangères en Long (convention du socle : pas de relation JPA vers les tables du socle). */
@Entity
@Table(name = "optimisation_tournee")
public class OptimisationTourneeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "tournee_origine_id", nullable = false)
    Long tourneeOrigineId;
    @Column(name = "tournee_optimisee_id", nullable = false)
    Long tourneeOptimiseeId;
    @Column(name = "date_calcul", nullable = false)
    LocalDateTime dateCalcul;
    @Column(name = "km_ordre_saisi", nullable = false)
    Double kmOrdreSaisi;
    @Column(name = "km_saisi_deux_opt", nullable = false)
    Double kmSaisiDeuxOpt;
    @Column(name = "km_voisin_deux_opt", nullable = false)
    Double kmVoisinDeuxOpt;
    @Column(name = "methode_gagnante", nullable = false)
    String methodeGagnante;
    @Column(name = "mesure", nullable = false)
    String mesure;
    @Column(name = "trajets_vol_oiseau", nullable = false)
    Integer trajetsVolOiseau;
    @Column(name = "trajets_total", nullable = false)
    Integer trajetsTotal;
    @Column(name = "duree_conduite_min", nullable = false)
    Integer dureeConduiteMin;
    @Column(name = "duree_service_min", nullable = false)
    Integer dureeServiceMin;
    @Column(name = "alerte_duree", nullable = false)
    Boolean alerteDuree;
    @Column(name = "alerte_distance", nullable = false)
    Boolean alerteDistance;

    protected OptimisationTourneeEntity() {
        // requis par JPA
    }

    static OptimisationTourneeEntity depuis(OptimisationTournee o) {
        OptimisationTourneeEntity e = new OptimisationTourneeEntity();
        e.id = o.id();
        e.tourneeOrigineId = o.tourneeOrigineId();
        e.tourneeOptimiseeId = o.tourneeOptimiseeId();
        e.dateCalcul = o.dateCalcul();
        e.kmOrdreSaisi = o.kmOrdreSaisi();
        e.kmSaisiDeuxOpt = o.kmSaisiDeuxOpt();
        e.kmVoisinDeuxOpt = o.kmVoisinDeuxOpt();
        e.methodeGagnante = o.methodeGagnante().name();
        e.mesure = o.mesure().name();
        e.trajetsVolOiseau = o.trajetsVolOiseau();
        e.trajetsTotal = o.trajetsTotal();
        e.dureeConduiteMin = o.dureeConduiteMin();
        e.dureeServiceMin = o.dureeServiceMin();
        e.alerteDuree = o.alerteDuree();
        e.alerteDistance = o.alerteDistance();
        return e;
    }

    OptimisationTournee versDomaine() {
        return new OptimisationTournee(id, tourneeOrigineId, tourneeOptimiseeId, dateCalcul, kmOrdreSaisi, kmSaisiDeuxOpt,
                kmVoisinDeuxOpt, MethodeDepart.valueOf(methodeGagnante), Mesure.valueOf(mesure), trajetsVolOiseau,
                trajetsTotal, dureeConduiteMin, dureeServiceMin, alerteDuree, alerteDistance);
    }
}
