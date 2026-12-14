package fr.miage.revive.socle.adapter.in.web;

import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

/**
 * Vérifie que le jeu de démonstration (db/demo) se charge sur le vrai schéma et se relit par l'API.
 * Base H2 dédiée (« demo ») pour ne pas mélanger ces données avec celles de SocleApiIT.
 */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:demo;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.flyway.locations=classpath:db/migration,classpath:db/demo"})
@AutoConfigureMockMvc
class DonneesDemoIT {

    @Autowired
    private MockMvc mvc;

    @Test
    void leJeuDeDemonstrationEstCompletEtLisible() throws Exception {
        // 18 collectes du socle + 14 de la journée chargée de F08 (R__donnees_demo_f08_planification.sql)
        mvc.perform(get("/api/v1/collectes")).andExpect(status().isOk()).andExpect(jsonPath("$", hasSize(32)));
        mvc.perform(get("/api/v1/lots")).andExpect(jsonPath("$", hasSize(38)));
        mvc.perform(get("/api/v1/lots").param("statut", "EN_STOCK")).andExpect(jsonPath("$", hasSize(4)));
        mvc.perform(get("/api/v1/associations")).andExpect(jsonPath("$", hasSize(5)));
        mvc.perform(get("/api/v1/besoins").param("statut", "OUVERT")).andExpect(jsonPath("$", hasSize(13)));
        mvc.perform(get("/api/v1/vehicules").param("disponible", "true")).andExpect(jsonPath("$", hasSize(3)));
        mvc.perform(get("/api/v1/equipes")).andExpect(jsonPath("$", hasSize(3)));
        mvc.perform(get("/api/v1/depots")).andExpect(jsonPath("$", hasSize(2)));
    }

    @Test
    void laTourneeDExempleGardeSonOrdreDePassage() throws Exception {
        mvc.perform(get("/api/v1/tournees"))
                .andExpect(jsonPath("$", hasSize(1)))
                .andExpect(jsonPath("$[0].reference").value("TOUR-0001"))
                .andExpect(jsonPath("$[0].collectesOrdonnees", hasSize(2)));
    }
}
