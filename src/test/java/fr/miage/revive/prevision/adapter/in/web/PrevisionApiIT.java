package fr.miage.revive.prevision.adapter.in.web;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.everyItem;
import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.is;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.jayway.jsonpath.JsonPath;
import java.util.List;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.web.servlet.MockMvc;

/**
 * API F01 de bout en bout, sur le vrai schéma et le jeu de démo (socle + historique synthétique F01).
 * Base H2 dédiée pour ne pas mélanger ces données avec celles des autres tests.
 */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:f01;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.flyway.locations=classpath:db/migration,classpath:db/demo"})
@AutoConfigureMockMvc
class PrevisionApiIT {

    @Autowired
    private MockMvc mvc;

    @Autowired
    private JdbcTemplate jdbc;

    private long zone(String code) {
        return jdbc.queryForObject("SELECT id FROM zone WHERE code = ?", Long.class, code);
    }

    private long categorie(String code) {
        return jdbc.queryForObject("SELECT id FROM categorie_objet WHERE code = ?", Long.class, code);
    }

    @Test
    void uneZoneAvecHistoriqueRecoitUnePrevisionParCategorieSurToutLHorizon() throws Exception {
        mvc.perform(get("/api/v1/previsions").param("zoneId", String.valueOf(zone("PARIS_NORD"))).param("horizon", "4"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.horizon").value(4))
                .andExpect(jsonPath("$.previsions", hasSize(5)))
                .andExpect(jsonPath("$.previsions[*].methode", everyItem(is("REGRESSION"))))
                .andExpect(jsonPath("$.previsions[0].semaines", hasSize(4)))
                .andExpect(jsonPath("$.previsions[0].evaluation.semainesTest").isNumber());
    }

    @Test
    void surUneCategorieSaisonniereLeModeleBatLaBaseline() throws Exception {
        String corps = mvc.perform(get("/api/v1/previsions").param("zoneId", String.valueOf(zone("PARIS_NORD"))).param("horizon", "4"))
                .andReturn().getResponse().getContentAsString();
        List<Boolean> meilleur = JsonPath.read(corps,
                "$.previsions[?(@.categorieId == " + categorie("VETEMENTS") + ")].evaluation.modeleMeilleurQueBaseline");
        assertThat(meilleur).containsExactly(true);
    }

    @Test
    void uneSerieTropCourteEstPrevueParLaBaseline() throws Exception {
        // Sport à Paris Sud : 8 semaines seulement dans l'historique de démo
        String corps = mvc.perform(get("/api/v1/previsions").param("zoneId", String.valueOf(zone("PARIS_SUD"))).param("horizon", "4"))
                .andReturn().getResponse().getContentAsString();
        List<String> methodes = JsonPath.read(corps, "$.previsions[?(@.categorieId == " + categorie("SPORT") + ")].methode");
        assertThat(methodes).containsExactly("BASELINE");
    }

    @Test
    void uneZoneSansAssociationRecoitLeRepliSurLesAutresZones() throws Exception {
        mvc.perform(get("/api/v1/previsions").param("zoneId", String.valueOf(zone("PARIS_CENTRE"))).param("horizon", "2"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.previsions", hasSize(10)))
                .andExpect(jsonPath("$.previsions[*].methode", everyItem(is("REPLI_AUTRES_ZONES"))));
    }

    @Test
    void uneZoneInconnueRenvoie404() throws Exception {
        mvc.perform(get("/api/v1/previsions").param("zoneId", "999999").param("horizon", "4"))
                .andExpect(status().isNotFound())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")));
    }

    @Test
    void unHorizonHorsBornesOuAbsentRenvoie400() throws Exception {
        String nord = String.valueOf(zone("PARIS_NORD"));
        mvc.perform(get("/api/v1/previsions").param("zoneId", nord).param("horizon", "0")).andExpect(status().isBadRequest());
        mvc.perform(get("/api/v1/previsions").param("zoneId", nord).param("horizon", "13")).andExpect(status().isBadRequest());
        mvc.perform(get("/api/v1/previsions").param("zoneId", nord)).andExpect(status().isBadRequest());
    }
}
