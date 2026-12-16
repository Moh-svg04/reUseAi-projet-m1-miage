package fr.miage.revive.affectationequipes.application.port.in;

import fr.miage.revive.affectationequipes.domain.algo.MethodeAffectation;
import fr.miage.revive.affectationequipes.domain.model.AffectationDuJour;
import fr.miage.revive.affectationequipes.domain.model.JourAAffecter;
import java.time.LocalDate;
import java.util.List;

/** Cas d'utilisation F07 : confier les collectes d'un jour aux équipes. */
public interface AffecterCollectes {

    /** Capacité retenue pour une équipe sans ligne dans capacite_equipe. */
    int CAPACITE_PAR_DEFAUT = 5;

    /** Jours qui ont des collectes « à planifier », du plus ancien au plus récent. */
    List<JourAAffecter> jours();

    /** Affecte les collectes « à planifier » du jour aux équipes disponibles, avec la méthode choisie. */
    AffectationDuJour affecter(LocalDate jour, MethodeAffectation methode);
}
