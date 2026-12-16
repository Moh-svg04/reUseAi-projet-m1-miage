package fr.miage.revive.affectationequipes.application.port.out;

import java.util.Map;
import java.util.Set;

/** Données propres à F07 (tables competence, equipe_competence, collecte_competence, capacite_equipe). */
public interface DonneesAffectation {

    /** code → libellé, par exemple PORTAGE_LOURD → « Meubles lourds ». */
    Map<String, String> libellesCompetences();

    /** id d'équipe → compétences de l'équipe. */
    Map<Long, Set<String>> competencesDesEquipes();

    /** id de collecte → compétences exigées par la collecte (absente = aucune exigence). */
    Map<Long, Set<String>> competencesDesCollectes();

    /** id d'équipe → nombre maximal de collectes par jour. */
    Map<Long, Integer> capacitesDesEquipes();
}
