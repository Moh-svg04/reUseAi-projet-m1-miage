package fr.miage.revive.appariement.adapter.in.web;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.greaterThanOrEqualTo;
import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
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
 * API de F02 de bout en bout : contexte complet, H2 + migrations réelles (dont V102) + jeu de démonstration.
 * Base H2 dédiée (« f02 ») : la validation d'un plan modifie des lots, cela ne doit pas gêner DonneesDemoIT.
 * Les vérifications ne dépendent pas de la date du jour (les dates limites de la démo finiront par expirer).
 */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:f02;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.flyway.locations=classpath:db/migration,classpath:db/demo"})
@AutoConfigureMockMvc
class AppariementApiIT {

    private static final String VALIDE = "{\"statut\": \"VALIDE\"}";

    @Autowired
    private MockMvc mvc;

    @Test
    void parcoursComplet_calculer_consulter_valider_puisRevaliderDonne409() throws Exception {
        String plan = mvc.perform(post("/api/v1/appariements"))
                .andExpect(status().isCreated())
                .andExpect(header().string("Location", containsString("/api/v1/appariements/")))
                .andExpect(jsonPath("$.statut").value("PROPOSE"))
                .andReturn().getResponse().getContentAsString();
        int id = JsonPath.read(plan, "$.id");
        List<Integer> lotsAffectes = JsonPath.read(plan, "$.affectations[*].lotId");
        List<Integer> lotsNonAttribues = JsonPath.read(plan, "$.lotsNonAttribues");
        // La démo du socle a 4 lots EN_STOCK, tous en bon état : chacun est soit affecté, soit non attribué.
        org.assertj.core.api.Assertions.assertThat(lotsAffectes.size() + lotsNonAttribues.size()).isEqualTo(4);

        mvc.perform(get("/api/v1/appariements/{id}", id))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value(id));
        mvc.perform(get("/api/v1/appariements")).andExpect(jsonPath("$", hasSize(greaterThanOrEqualTo(1))));

        mvc.perform(patch("/api/v1/appariements/{id}/statut", id).contentType(MediaType.APPLICATION_JSON).content(VALIDE))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.statut").value("VALIDE"));
        for (Integer lotId : lotsAffectes) {
            mvc.perform(get("/api/v1/lots/{id}", lotId)).andExpect(jsonPath("$.statut").value("AFFECTE"));
        }

        mvc.perform(patch("/api/v1/appariements/{id}/statut", id).contentType(MediaType.APPLICATION_JSON).content(VALIDE))
                .andExpect(status().isConflict())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")));
    }

    @Test
    void statutInvalide_400() throws Exception {
        String plan = mvc.perform(post("/api/v1/appariements")).andReturn().getResponse().getContentAsString();
        int id = JsonPath.read(plan, "$.id");

        mvc.perform(patch("/api/v1/appariements/{id}/statut", id).contentType(MediaType.APPLICATION_JSON)
                        .content("{\"statut\": \"PROPOSE\"}"))
                .andExpect(status().isBadRequest());
        mvc.perform(patch("/api/v1/appariements/{id}/statut", id).contentType(MediaType.APPLICATION_JSON)
                        .content("{\"statut\": \"N_IMPORTE_QUOI\"}"))
                .andExpect(status().isBadRequest());
        mvc.perform(patch("/api/v1/appariements/{id}/statut", id).contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isBadRequest());
    }

    @Test
    void planInconnu_404EnProblemJson() throws Exception {
        mvc.perform(get("/api/v1/appariements/{id}", 999_999))
                .andExpect(status().isNotFound())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")));
    }
}
