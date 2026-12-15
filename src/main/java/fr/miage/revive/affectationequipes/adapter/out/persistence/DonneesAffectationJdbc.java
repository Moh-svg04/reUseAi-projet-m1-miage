package fr.miage.revive.affectationequipes.adapter.out.persistence;

import fr.miage.revive.affectationequipes.application.port.out.DonneesAffectation;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

/**
 * Lecture des tables de F07 (migration V107) par de simples requêtes SQL : ce sont des tables d'association
 * à deux colonnes, sans comportement, pour lesquelles des entités JPA n'apporteraient rien.
 */
@Component
class DonneesAffectationJdbc implements DonneesAffectation {

    private final JdbcTemplate jdbc;

    DonneesAffectationJdbc(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @Override
    public Map<String, String> libellesCompetences() {
        Map<String, String> libelles = new HashMap<>();
        jdbc.query("SELECT code, libelle FROM competence", rs -> {
            libelles.put(rs.getString("code"), rs.getString("libelle"));
        });
        return libelles;
    }

    @Override
    public Map<Long, Set<String>> competencesDesEquipes() {
        return parId("SELECT equipe_id AS id, competence_code AS code FROM equipe_competence");
    }

    @Override
    public Map<Long, Set<String>> competencesDesCollectes() {
        return parId("SELECT collecte_id AS id, competence_code AS code FROM collecte_competence");
    }

    @Override
    public Map<Long, Integer> capacitesDesEquipes() {
        Map<Long, Integer> capacites = new HashMap<>();
        jdbc.query("SELECT equipe_id, collectes_max_jour FROM capacite_equipe", rs -> {
            capacites.put(rs.getLong("equipe_id"), rs.getInt("collectes_max_jour"));
        });
        return capacites;
    }

    private Map<Long, Set<String>> parId(String sql) {
        Map<Long, Set<String>> resultat = new HashMap<>();
        jdbc.query(sql, rs -> {
            resultat.computeIfAbsent(rs.getLong("id"), cle -> new HashSet<>()).add(rs.getString("code"));
        });
        return resultat;
    }
}
