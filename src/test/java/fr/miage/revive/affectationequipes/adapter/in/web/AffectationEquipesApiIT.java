package fr.miage.revive.affectationequipes.adapter.in.web;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

/**
 * API F07 de bout en bout sur le jeu de démonstration complet (base H2 dédiée « f07 ») : la journée du 15/12 de F08,
 * les compétences et capacités de R__donnees_demo_suite_f07_affectationequipes.sql et les distances routières de F04.
 */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:f07;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.flyway.locations=classpath:db/migration,classpath:db/demo"})
@AutoConfigureMockMvc
class AffectationEquipesApiIT {

    private static final String JOUR_DEMO = "2026-12-15";

    @Autowired
    private MockMvc mvc;

    @Test
    void leFlotAffecteLes14CollectesDuJourDeDemonstration() throws Exception {
        mvc.perform(get("/api/v1/affectations-equipes").param("jour", JOUR_DEMO))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.methode").value("FLOT"))
                .andExpect(jsonPath("$.nombreCollectes").value(14))
                .andExpect(jsonPath("$.collectesAffectees").value(14))
                .andExpect(jsonPath("$.collectesSansEquipe").value(0))
                .andExpect(jsonPath("$.distancesEstimees").value(false))
                .andExpect(jsonPath("$.equipes", hasSize(3)))
                .andExpect(jsonPath("$.lignes[13].collecte").value("COL-F08-14"))
                .andExpect(jsonPath("$.lignes[13].equipe").value("EQ-02"));
    }

    @Test
    void laComparaisonMontreLaCollecteQueLeGloutonLaisseSansEquipe() throws Exception {
        mvc.perform(get("/api/v1/affectations-equipes/comparaison").param("jour", JOUR_DEMO))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.flot.collectesAffectees").value(14))
                .andExpect(jsonPath("$.glouton.collectesAffectees").value(13))
                .andExpect(jsonPath("$.collectesEnPlus").value(1))
                .andExpect(jsonPath("$.glouton.lignes[13].equipe").doesNotExist())
                .andExpect(jsonPath("$.glouton.lignes[13].raison", containsString("au complet")));
    }

    @Test
    void leJourDeDemonstrationFaitPartieDesJoursProposes() throws Exception {
        mvc.perform(get("/api/v1/affectations-equipes/jours"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[*].jour", hasItem(JOUR_DEMO)));
    }

    @Test
    void unJourMalEcritOuUneMethodeInconnueDonnent400() throws Exception {
        mvc.perform(get("/api/v1/affectations-equipes").param("jour", "15/12/2026"))
                .andExpect(status().isBadRequest())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")));
        mvc.perform(get("/api/v1/affectations-equipes"))
                .andExpect(status().isBadRequest());
        mvc.perform(get("/api/v1/affectations-equipes").param("jour", JOUR_DEMO).param("methode", "HASARD"))
                .andExpect(status().isBadRequest());
    }
}
