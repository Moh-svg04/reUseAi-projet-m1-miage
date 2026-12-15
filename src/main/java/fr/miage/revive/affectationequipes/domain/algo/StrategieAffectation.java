package fr.miage.revive.affectationequipes.domain.algo;

import fr.miage.revive.affectationequipes.domain.model.ProblemeAffectation;
import fr.miage.revive.affectationequipes.domain.model.ResultatAffectation;

/** Méthode d'affectation (pattern Strategy) : le flot de coût minimum ou la méthode gloutonne de comparaison. */
public interface StrategieAffectation {

    ResultatAffectation affecter(ProblemeAffectation probleme);
}
