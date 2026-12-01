package fr.miage.revive.itineraire.adapter.in.web;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.greaterThan;
import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import fr.miage.revive.socle.domain.model.Coordonnees;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.web.servlet.MockMvc;

/**
 * API F04 de bout en bout, sur le vrai schéma (migrations V2, V3 et V104) et un PETIT réseau inséré par le test.
 * On n'utilise volontairement pas le réseau OpenStreetMap du jeu de démo : le test ne dépend ni d'Internet
 * ni de la taille des données importées, et ses résultats attendus se vérifient à la main.
 * <pre>
 *              2                  1–2, 2–3 : double sens, détour 10 %
 *   DEP-T1   /   \   DEP-T2       1 → 4 → 3 : sens unique, détour 5 % (plus court à l'aller)
 *        1         3
 *          \     /                5 : nœud isolé (à côté de DEP-ISOLE)
 *            4  →
 * </pre>
 */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:f04;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.flyway.locations=classpath:db/migration"})
@AutoConfigureMockMvc
class ItineraireApiIT {

    private static final double[][] NOEUDS = {
            {1, 48.8501, 2.3401}, {2, 48.8520, 2.3500}, {3, 48.8501, 2.3599}, {4, 48.8480, 2.3500}, {5, 48.8701, 2.3501}};

    @Autowired
    private MockMvc mvc;

    @Autowired
    private JdbcTemplate jdbc;

    @BeforeEach
    void preparerLeReseau() {
        if (jdbc.queryForObject("SELECT COUNT(*) FROM noeud_routier", Integer.class) > 0) {
            return;
        }
        depot("DEP-T1", 48.8500, 2.3400);
        depot("DEP-T2", 48.8500, 2.3600);
        depot("DEP-ISOLE", 48.8700, 2.3500);
        depot("DEP-LOIN", 48.9500, 2.5000);
        for (double[] n : NOEUDS) {
            jdbc.update("INSERT INTO noeud_routier (id, latitude, longitude) VALUES (?, ?, ?)", (long) n[0], n[1], n[2]);
        }
        troncon(1, 2, 1.10, 30);
        troncon(2, 1, 1.10, 30);
        troncon(2, 3, 1.10, 30);
        troncon(3, 2, 1.10, 30);
        troncon(1, 4, 1.05, 50); // sens unique 1 → 4 → 3
        troncon(4, 3, 1.05, 50);
    }

    private void depot(String reference, double latitude, double longitude) {
        jdbc.update("INSERT INTO depot (reference, nom, rue, code_postal, ville, latitude, longitude, zone_id) "
                + "VALUES (?, ?, '1 rue du test', '75001', 'Paris', ?, ?, (SELECT id FROM zone WHERE code = 'PARIS_CENTRE'))",
                reference, "Dépôt " + reference, latitude, longitude);
    }

    /** Tronçon orienté, de longueur = ligne droite × détour (respecte l'invariant du graphe). */
    private void troncon(int origine, int destination, double detour, double vitesseKmh) {
        Coordonnees a = new Coordonnees(NOEUDS[origine - 1][1], NOEUDS[origine - 1][2]);
        Coordonnees b = new Coordonnees(NOEUDS[destination - 1][1], NOEUDS[destination - 1][2]);
        double longueur = a.distanceKm(b) * 1000 * detour;
        jdbc.update("INSERT INTO troncon_routier (noeud_origine_id, noeud_destination_id, longueur_m, duree_s, type_voie) "
                + "VALUES (?, ?, ?, ?, 'residential')", origine, destination, longueur, longueur / (vitesseKmh / 3.6));
    }

    @Test
    void alleParLeSensUniqueQuiEstPlusCourt() throws Exception {
        mvc.perform(get("/api/v1/itineraires").param("depart", "DEP-T1").param("arrivee", "DEP-T2"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.critere").value("DISTANCE"))
                .andExpect(jsonPath("$.algorithme").value("DIJKSTRA"))
                .andExpect(jsonPath("$.nombreTroncons").value(2))
                .andExpect(jsonPath("$.trace", hasSize(5)))
                .andExpect(jsonPath("$.trace[2].latitude").value(48.8480))
                .andExpect(jsonPath("$.distanceKm").value(greaterThan(1.5)))
                .andExpect(jsonPath("$.depart.type").value("DEPOT"));
    }

    @Test
    void auRetourLeSensUniqueEstInterditDoncOnPasseParLAutreCote() throws Exception {
        mvc.perform(get("/api/v1/itineraires").param("depart", "DEP-T2").param("arrivee", "DEP-T1")
                        .param("algorithme", "a_etoile"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.algorithme").value("A_ETOILE"))
                .andExpect(jsonPath("$.trace[2].latitude").value(48.8520));
    }

    @Test
    void unLieuInconnuDonne404EnProblemJson() throws Exception {
        mvc.perform(get("/api/v1/itineraires").param("depart", "DEP-T1").param("arrivee", "COL-999"))
                .andExpect(status().isNotFound())
                .andExpect(header().string("Content-Type", containsString("application/problem+json")))
                .andExpect(jsonPath("$.detail", containsString("COL-999")));
    }

    @Test
    void sansCheminPossibleOnObtient404() throws Exception {
        mvc.perform(get("/api/v1/itineraires").param("depart", "DEP-ISOLE").param("arrivee", "DEP-T1"))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.detail", containsString("Itinéraire")));
    }

    @Test
    void unLieuLoinDeToutesLesRoutesDonne400() throws Exception {
        mvc.perform(get("/api/v1/itineraires").param("depart", "DEP-LOIN").param("arrivee", "DEP-T1"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.detail", containsString("hors de la zone couverte")));
    }

    @Test
    void unCritereInconnuDonne400() throws Exception {
        mvc.perform(get("/api/v1/itineraires").param("depart", "DEP-T1").param("arrivee", "DEP-T2").param("critere", "PRIX"))
                .andExpect(status().isBadRequest());
    }

    @Test
    void unParametreManquantDonne400() throws Exception {
        mvc.perform(get("/api/v1/itineraires").param("depart", "DEP-T1"))
                .andExpect(status().isBadRequest());
    }

    @Test
    void lEtatDuReseauDonneSaTaille() throws Exception {
        mvc.perform(get("/api/v1/itineraires/reseau"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.charge").value(true))
                .andExpect(jsonPath("$.nombreNoeuds").value(5))
                .andExpect(jsonPath("$.nombreTroncons").value(6));
    }

    @Test
    void lesLieuxReliablesSontListes() throws Exception {
        mvc.perform(get("/api/v1/itineraires/lieux"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[*].reference", hasItem("DEP-T1")));
    }
}
