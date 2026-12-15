package fr.miage.revive.reapprovisionnement.service;

import fr.miage.revive.reapprovisionnement.model.EtatStockCategorie;
import fr.miage.revive.reapprovisionnement.model.MetriquesEvaluation;
import fr.miage.revive.reapprovisionnement.model.ParametresPolitique;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.Collections;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class SimulateurEvaluationServiceTest {

    private SimulateurEvaluationService simulateur;
    private ParametresPolitique paramsDefaut;

    @BeforeEach
    void setUp() {
        ReapprovisionnementService reapproService = new ReapprovisionnementService();
        // Remplacer par new SimulateurEvaluationService() si ton constructeur est sans paramètre
        simulateur = new SimulateurEvaluationService(reapproService);
        paramsDefaut = new ParametresPolitique(1.65, 50, 7, 5, 10);
    }

    @Test
    @DisplayName("Simulation 30 jours : déclenche des collectes et calcule les 4 KPIs")
    void testSimulationHorizon30Jours() {
        EtatStockCategorie etatInitial = new EtatStockCategorie(
                "CAT-MOB", "Mobilier & Chaises",
                15, 0, 4.0, 1.0, 2.0, 0.3, 30, 0.0
        );
        List<Integer> demandes = Collections.nCopies(30, 4);

        MetriquesEvaluation metriques = simulateur.simulerSurHistorique(etatInitial, demandes, paramsDefaut);

        assertEquals("CAT-MOB", metriques.getCategorieId());
        assertEquals(30, metriques.getHorizonJours());
        assertTrue(metriques.getNombreCollectesDeclenchees() >= 1);
        assertTrue(metriques.getStockMoyen() > 0);
        assertTrue(metriques.getTauxRuptureJours() >= 0.0 && metriques.getTauxRuptureJours() <= 1.0);
        assertTrue(metriques.getTauxObjetsInutilises() >= 0.0 && metriques.getTauxObjetsInutilises() <= 1.0);
    }

    @Test
    @DisplayName("Rupture initiale : comptabilise les jours de rupture pendant le délai d'approvisionnement")
    void testRupturePendantDelaiCollecte() {
        // Stock initial nul et délai de 3 jours avec demande de 5 unités/jour
        EtatStockCategorie etatVide = new EtatStockCategorie(
                "CAT-RUPT", "Catégorie en rupture",
                0, 0, 5.0, 1.0, 3.0, 0.2, 30, 0.0
        );
        List<Integer> demandes = Collections.nCopies(30, 5);

        MetriquesEvaluation metriques = simulateur.simulerSurHistorique(etatVide, demandes, paramsDefaut);

        assertTrue(metriques.getTauxRuptureJours() > 0.0, "Des jours de rupture doivent être détectés avant la première livraison");
        assertTrue(metriques.getTauxDemandeNonSatisfaite() > 0.0);
        assertTrue(metriques.getNombreCollectesDeclenchees() >= 1);
    }

    @Test
    @DisplayName("Sensibilité à Z : un niveau de service de 99 % maintient un stock moyen >= à 90 %")
    void testImpactNiveauDeServiceSurStock() {
        EtatStockCategorie etatInitial = new EtatStockCategorie(
                "CAT-TEST", "Catégorie Test",
                12, 0, 5.0, 2.0, 3.0, 1.0, 30, 0.0
        );
        List<Integer> demandes = Collections.nCopies(30, 5);

        ParametresPolitique service90 = new ParametresPolitique(1.28, 100, 7, 5, 10);
        ParametresPolitique service99 = new ParametresPolitique(2.33, 100, 7, 5, 10);

        MetriquesEvaluation res90 = simulateur.simulerSurHistorique(etatInitial, demandes, service90);
        MetriquesEvaluation res99 = simulateur.simulerSurHistorique(etatInitial, demandes, service99);

        assertTrue(res99.getStockMoyen() >= res90.getStockMoyen(),
                "Un coefficient Z plus élevé doit générer un tampon de sécurité supérieur ou égal");
    }
}