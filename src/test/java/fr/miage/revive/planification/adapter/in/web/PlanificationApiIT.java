package fr.miage.revive.planification.adapter.in.web;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.greaterThanOrEqualTo;
import static org.hamcrest.Matchers.hasItem;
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
 * API de F08 de bout en bout : contexte complet, H2 + migrations réelles (dont V108) + jeu de démonstration.
 * Base H2 dédiée (« f08 ») : la validation d'un planning modifie des collectes, cela ne doit pas gêner les autres tests.
 * Le 15 décembre 2026 est la journée chargée de R__donnees_demo_f08_planification.sql.
 */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:f08;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.flyway.locations=classpath:db/migration,classpath:db/demo"})
@AutoConfigureMockMvc
class PlanificationApiIT {

    private static final String JOUR_DEMO = "2026-12-15";
    private static final String VALIDE = "{\"statut\": \"VALIDE\"}";

    @Autowired
    private MockMvc mvc;

    /** Un seul parcours, dans l'ordre : comparer, planifier, consulter, valider, revalider (409). */
    @Test
    void parcoursComplet_comparer_planifier_valider_puisRevaliderDonne409() throws Exception {
        // Comparaison sur la journée de démo : les chiffres annoncés dans la fiche et dans le fichier de démo.
        mvc.perform(get("/api/v1/planifications/comparaison").param("jour", JOUR_DEMO))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.glouton.nombrePlanifiees").value(10))
                .andExpect(jsonPath("$.glouton.trajetTotalMin").value(116))
                .andExpect(jsonPath("$.recherche.nombrePlanifiees").value(11))
                .andExpect(jsonPath("$.recherche.trajetTotalMin").value(58))
                .andExpect(jsonPath("$.recherche.complete").value(true))
                .andExpect(jsonPath("$.recherche.id").doesNotExist());

        String planning = mvc.perform(post("/api/v1/planifications").param("jour", JOUR_DEMO))
                .andExpect(status().isCreated())
                .andExpect(header().string("Location", containsString("/api/v1/planifications/")))
                .andExpect(jsonPath("$.statut").value("PROPOSE"))
                .andExpect(jsonPath("$.methode").value("RECHERCHE"))
                .andExpect(jsonPath("$.passages", hasSize(11)))
                .andExpect(jsonPath("$.nonPlanifiees", hasSize(3)))
                .andExpect(jsonPath("$.nonPlanifiees[*].raison", hasItem("CRENEAU_TROP_COURT")))
                .andExpect(jsonPath("$.nonPlanifiees[*].raison", hasItem("HORS_HORAIRES_EQUIPES")))
                .andReturn().getResponse().getContentAsString();
        int id = JsonPath.read(planning, "$.id");
        List<Integer> placees = JsonPath.read(planning, "$.passages[*].collecteId");

        mvc.perform(get("/api/v1/planifications/{id}", id))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value(id))
                .andExpect(jsonPath("$.passages", hasSize(11)));
        mvc.perform(get("/api/v1/planifications")).andExpect(jsonPath("$", hasSize(greaterThanOrEqualTo(1))));

        mvc.perform(patch("/api/v1/planifications/{id}/statut", id).contentType(MediaType.APPLICATION_JSON).content(VALIDE))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.statut").value("VALIDE"));
        for (Integer collecteId : placees) {
            mvc.perform(get("/api/v1/collectes/{id}", collecteId)).andExpect(jsonPath("$.statut").value("PLANIFIEE"));
        }
        mvc.perform(get("/api/v1/tournees")).andExpect(jsonPath("$[*].origine", hasItem("F08")));

        mvc.perform(patch("/api/v1/planifications/{id}/statut", id).contentType(MediaType.APPLICATION_JSON).content(VALIDE))
                .andExpect(status().isConflict())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")));
    }

    @Test
    void unJourSansCollecteDonneUnPlanningVide() throws Exception {
        mvc.perform(post("/api/v1/planifications").param("jour", "2027-06-01").param("methode", "glouton"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.methode").value("GLOUTON"))
                .andExpect(jsonPath("$.passages", hasSize(0)))
                .andExpect(jsonPath("$.nonPlanifiees", hasSize(0)));
    }

    @Test
    void jourAbsentOuMalEcritOuMethodeInconnue_400() throws Exception {
        mvc.perform(post("/api/v1/planifications"))
                .andExpect(status().isBadRequest())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")));
        mvc.perform(post("/api/v1/planifications").param("jour", "15/12/2026")).andExpect(status().isBadRequest());
        mvc.perform(post("/api/v1/planifications").param("jour", JOUR_DEMO).param("methode", "HASARD"))
                .andExpect(status().isBadRequest());
        mvc.perform(get("/api/v1/planifications/comparaison")).andExpect(status().isBadRequest());
    }

    @Test
    void planningInconnu_404() throws Exception {
        mvc.perform(get("/api/v1/planifications/{id}", 999999))
                .andExpect(status().isNotFound())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")));
    }

    @Test
    void statutInvalide_400() throws Exception {
        String planning = mvc.perform(post("/api/v1/planifications").param("jour", "2027-06-02"))
                .andReturn().getResponse().getContentAsString();
        int id = JsonPath.read(planning, "$.id");

        mvc.perform(patch("/api/v1/planifications/{id}/statut", id).contentType(MediaType.APPLICATION_JSON)
                        .content("{\"statut\": \"PROPOSE\"}"))
                .andExpect(status().isBadRequest());
        mvc.perform(patch("/api/v1/planifications/{id}/statut", id).contentType(MediaType.APPLICATION_JSON)
                        .content("{\"statut\": \"N_IMPORTE_QUOI\"}"))
                .andExpect(status().isBadRequest());
        mvc.perform(patch("/api/v1/planifications/{id}/statut", id).contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isBadRequest());
    }
}
