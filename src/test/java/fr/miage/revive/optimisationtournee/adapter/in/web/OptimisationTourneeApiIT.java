package fr.miage.revive.optimisationtournee.adapter.in.web;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.everyItem;
import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.is;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.jayway.jsonpath.JsonPath;
import java.util.List;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

/**
 * API de F06 de bout en bout : contexte complet, H2 + migrations réelles (dont V106) + jeu de démonstration
 * (dont la carte routière de F04). Base H2 dédiée (« f06 ») : optimiser annule des tournées, cela ne doit pas
 * gêner DonneesDemoIT.
 */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:f06;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.flyway.locations=classpath:db/migration,classpath:db/demo"})
@AutoConfigureMockMvc
class OptimisationTourneeApiIT {

    private static final String URL = "/api/v1/optimisations-tournee";

    @Autowired
    private MockMvc mvc;

    @Test
    void parcoursComplet_tourneeDExemple_optimisation_puisReoptimiserLAncienneDonne409() throws Exception {
        // la démo du socle a 15 collectes à planifier : 3 tournées de 5 adresses
        String exemples = mvc.perform(post(URL + "/tournees-exemple"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$", hasSize(3)))
                .andExpect(jsonPath("$[*].statut", everyItem(is("BROUILLON"))))
                .andExpect(jsonPath("$[0].collectesOrdonnees", hasSize(5)))
                .andReturn().getResponse().getContentAsString();
        int tourneeId = JsonPath.read(exemples, "$[0].id");
        String exemple = mvc.perform(get("/api/v1/tournees/{id}", tourneeId)).andReturn().getResponse().getContentAsString();

        String optimisation = mvc.perform(post(URL).contentType(MediaType.APPLICATION_JSON)
                        .content("{\"tourneeId\": " + tourneeId + "}"))
                .andExpect(status().isCreated())
                .andExpect(header().string("Location", containsString(URL + "/")))
                .andExpect(jsonPath("$.tourneeOrigineId").value(tourneeId))
                .andReturn().getResponse().getContentAsString();
        int optimisationId = JsonPath.read(optimisation, "$.id");
        int optimiseeId = JsonPath.read(optimisation, "$.tourneeOptimiseeId");
        double avant = ((Number) JsonPath.read(optimisation, "$.kmOrdreSaisi")).doubleValue();
        double apres = ((Number) JsonPath.read(optimisation, "$.kmApres")).doubleValue();
        assertThat(apres).isLessThanOrEqualTo(avant + 1e-9);

        mvc.perform(get("/api/v1/tournees/{id}", tourneeId)).andExpect(jsonPath("$.statut").value("ANNULEE"));
        String nouvelle = mvc.perform(get("/api/v1/tournees/{id}", optimiseeId))
                .andExpect(jsonPath("$.origine").value("F06"))
                .andExpect(jsonPath("$.collectesOrdonnees", hasSize(5)))
                .andReturn().getResponse().getContentAsString();
        List<Integer> ordreAvant = JsonPath.read(exemple, "$.collectesOrdonnees");
        List<Integer> ordreApres = JsonPath.read(nouvelle, "$.collectesOrdonnees");
        assertThat(ordreApres).containsExactlyInAnyOrderElementsOf(ordreAvant);

        mvc.perform(get(URL + "/{id}", optimisationId)).andExpect(status().isOk());
        mvc.perform(get(URL)).andExpect(status().isOk());

        mvc.perform(post(URL).contentType(MediaType.APPLICATION_JSON).content("{\"tourneeId\": " + tourneeId + "}"))
                .andExpect(status().isConflict())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")));
    }

    @Test
    void tourneeInconnue_404_optimisationInconnue_404() throws Exception {
        mvc.perform(post(URL).contentType(MediaType.APPLICATION_JSON).content("{\"tourneeId\": 999999}"))
                .andExpect(status().isNotFound())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")));
        mvc.perform(get(URL + "/{id}", 999_999)).andExpect(status().isNotFound());
    }

    @Test
    void corpsSansTournee_400() throws Exception {
        mvc.perform(post(URL).contentType(MediaType.APPLICATION_JSON).content("{}")).andExpect(status().isBadRequest());
    }
}
