package fr.miage.revive.socle.adapter.in.web;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.jayway.jsonpath.JsonPath;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.web.servlet.MockMvc;

/**
 * Test d'intégration du socle : contexte complet, H2 + migrations Flyway réelles (V2, V3),
 * validation du mapping JPA (ddl-auto=validate) et appels HTTP simulés, y compris les cas d'erreur.
 * Chaque test utilise ses propres références : la base est partagée entre les tests.
 */
@SpringBootTest
@AutoConfigureMockMvc
class SocleApiIT {

    @Autowired
    private MockMvc mvc;

    @Autowired
    private JdbcTemplate jdbc;

    @Test
    void leReferentielInitialEstCharge() throws Exception {
        mvc.perform(get("/api/v1/categories"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(10)))
                .andExpect(jsonPath("$[0].code").value("MOBILIER"));
        mvc.perform(get("/api/v1/zones")).andExpect(status().isOk()).andExpect(jsonPath("$", hasSize(4)));
    }

    @Test
    void creerUneCampagneRenvoie201AvecLocation() throws Exception {
        mvc.perform(post("/api/v1/campagnes").contentType(MediaType.APPLICATION_JSON).content(campagne("IT-CAMP-1")))
                .andExpect(status().isCreated())
                .andExpect(header().string("Location", containsString("/api/v1/campagnes/")))
                .andExpect(jsonPath("$.id").isNumber())
                .andExpect(jsonPath("$.statut").value("EN_COURS"));
    }

    @Test
    void uneReferenceDejaUtiliseeRenvoie409() throws Exception {
        mvc.perform(post("/api/v1/campagnes").contentType(MediaType.APPLICATION_JSON).content(campagne("IT-CAMP-2")))
                .andExpect(status().isCreated());
        mvc.perform(post("/api/v1/campagnes").contentType(MediaType.APPLICATION_JSON).content(campagne("IT-CAMP-2")))
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.title").value("Conflit"));
    }

    @Test
    void uneRessourceInexistanteRenvoie404AuFormatProblemJson() throws Exception {
        mvc.perform(get("/api/v1/collectes/999999"))
                .andExpect(status().isNotFound())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")))
                .andExpect(jsonPath("$.detail").value(containsString("Collecte")));
    }

    @Test
    void uneRequeteInvalideRenvoie400() throws Exception {
        mvc.perform(post("/api/v1/campagnes").contentType(MediaType.APPLICATION_JSON).content("{\"reference\":\"\"}"))
                .andExpect(status().isBadRequest());
        mvc.perform(get("/api/v1/lots").param("statut", "PERDU"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.detail").value(containsString("PERDU")));
    }

    @Test
    void parcoursCompletCampagneCollecteLotTournee() throws Exception {
        long campagneId = idCree("/api/v1/campagnes", campagne("IT-CAMP-3"));
        long collecteId = idCree("/api/v1/collectes", collecte("IT-COL-3", campagneId));
        long autreCollecteId = idCree("/api/v1/collectes", collecte("IT-COL-4", campagneId));

        idCree("/api/v1/lots", """
                {"reference":"IT-LOT-3","collecteId":%d,"categorieId":1,"titre":"Chaises","etat":"BON",
                 "quantite":4,"poidsKg":16.0,"volumeM3":0.6,"valeurEstimeeEuros":40}""".formatted(collecteId));
        mvc.perform(get("/api/v1/collectes/{id}/lots", collecteId))
                .andExpect(jsonPath("$", hasSize(1)))
                .andExpect(jsonPath("$[0].statut").value("A_COLLECTER"));

        mvc.perform(patch("/api/v1/collectes/{id}/statut", collecteId).contentType(MediaType.APPLICATION_JSON)
                        .content("{\"statut\":\"PLANIFIEE\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.statut").value("PLANIFIEE"));

        long depotId = creerDepot("IT-DEP-3");
        long tourneeId = idCree("/api/v1/tournees", """
                {"reference":"IT-TOUR-3","dateTournee":"2026-12-08","depotId":%d,"collectesOrdonnees":[%d,%d]}"""
                .formatted(depotId, autreCollecteId, collecteId));
        mvc.perform(get("/api/v1/tournees/{id}", tourneeId))
                .andExpect(jsonPath("$.collectesOrdonnees[0]").value(autreCollecteId))
                .andExpect(jsonPath("$.collectesOrdonnees[1]").value(collecteId))
                .andExpect(jsonPath("$.origine").value("MANUELLE"))
                .andExpect(jsonPath("$.statut").value("BROUILLON"));
    }

    @Test
    void uneTourneeVersUneCollecteInconnueRenvoie404() throws Exception {
        long depotId = creerDepot("IT-DEP-5");
        mvc.perform(post("/api/v1/tournees").contentType(MediaType.APPLICATION_JSON).content("""
                        {"reference":"IT-TOUR-5","dateTournee":"2026-12-08","depotId":%d,"collectesOrdonnees":[999999]}"""
                        .formatted(depotId)))
                .andExpect(status().isNotFound());
    }

    /** Pas d'API de création de dépôt (référentiel) : on l'insère directement en base pour le test. */
    private long creerDepot(String reference) {
        jdbc.update("""
                INSERT INTO depot (reference, nom, rue, code_postal, ville, latitude, longitude, zone_id)
                VALUES (?, 'Dépôt de test', '1 rue de test', '75019', 'Paris', 48.88, 2.37, 1)""", reference);
        return jdbc.queryForObject("SELECT id FROM depot WHERE reference = ?", Long.class, reference);
    }

    private long idCree(String url, String json) throws Exception {
        String corps = mvc.perform(post(url).contentType(MediaType.APPLICATION_JSON).content(json))
                .andExpect(status().isCreated())
                .andReturn().getResponse().getContentAsString();
        return ((Number) JsonPath.read(corps, "$.id")).longValue();
    }

    private static String campagne(String reference) {
        return """
                {"reference":"%s","nom":"Campagne de test","dateDebut":"2026-12-01","dateFin":"2027-01-31","statut":"EN_COURS"}"""
                .formatted(reference);
    }

    private static String collecte(String reference, long campagneId) {
        return """
                {"reference":"%s","campagneId":%d,
                 "adresse":{"rue":"12 rue Ordener","codePostal":"75018","ville":"Paris","latitude":48.8925,"longitude":2.349,"zoneId":1},
                 "dateCollecte":"2026-12-08","creneauDebut":"09:00","creneauFin":"11:00","dureeServiceMin":20,"coutEstimeEuros":25}"""
                .formatted(reference, campagneId);
    }
}
