package fr.miage.revive.reapprovisionnement.service;

import fr.miage.revive.reapprovisionnement.model.DecisionReapprovisionnement;
import fr.miage.revive.reapprovisionnement.model.EtatStockCategorie;
import fr.miage.revive.reapprovisionnement.model.ParametresPolitique;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class ReapprovisionnementServiceTest {

    private ReapprovisionnementService service;
    private ParametresPolitique paramsDefaut;

    @BeforeEach
    void setUp() {
        service = new ReapprovisionnementService();
        paramsDefaut = new ParametresPolitique(1.65, 50, 7, 5, 10);
    }

    @Test
    @DisplayName("Cas nominal : déclenche une collecte quand le stock net passe sous le seuil s")
    void testCasNominalDeclenchement() {
        // Mobilier : stockPhys=8, transit=2 (net=10), D=4.5, sigmaD=1.2, L=3.0, sigmaL=0.5
        EtatStockCategorie mobilier = new EtatStockCategorie(
                "CAT-MOB", "Mobilier & Chaises",
                8, 2, 4.5, 1.2, 3.0, 0.5, 30, 0.10
        );

        DecisionReapprovisionnement decision = service.evaluerCategorie(mobilier, paramsDefaut);

        assertTrue(decision.isDeclencherCollecte());
        assertEquals(10, decision.getPositionStockNette());
        assertEquals(5.05, decision.getStockSecurite(), 0.05);
        assertEquals(18.55, decision.getSeuilCommande(), 0.05);
        assertEquals(23, decision.getQuantiteACollecter()); // ceil(18.55 + 3*4.5) - 10 = 33 - 10
        assertEquals("NOMINAL", decision.getModeCalcul().toString());
        assertTrue(decision.getScorePriorite() > 0.4 && decision.getScorePriorite() < 0.5);
    }

    @Test
    @DisplayName("Stock suffisant : aucune collecte déclenchée si stock net > seuil s")
    void testStockSuffisant() {
        EtatStockCategorie electro = new EtatStockCategorie(
                "CAT-ELEC", "Petit Électroménager",
                25, 5, 3.0, 0.8, 2.0, 0.3, 45, 0.05
        );

        DecisionReapprovisionnement decision = service.evaluerCategorie(electro, paramsDefaut);

        assertFalse(decision.isDeclencherCollecte());
        assertEquals(30, decision.getPositionStockNette());
        assertEquals(0, decision.getQuantiteACollecter());
        assertEquals(0.0, decision.getScorePriorite(), 0.001);
    }

    @Test
    @DisplayName("Donnée corrompue : un stock physique négatif est ramené à 0 avec alerte")
    void testStockNegatifCorrige() {
        EtatStockCategorie stockCorrompu = new EtatStockCategorie(
                "CAT-ERR", "Test Stock Négatif",
                -4, 2, 3.0, 0.5, 2.0, 0.2, 20, 0.10
        );

        DecisionReapprovisionnement decision = service.evaluerCategorie(stockCorrompu, paramsDefaut);

        // -4 corrigé à 0 + 2 en transit = 2
        assertEquals(2, decision.getPositionStockNette());
        assertTrue(decision.getAnomalies().stream().anyMatch(a -> a.contains("STOCK_NEGATIF")));
    }

    @Test
    @DisplayName("Cas limite 1 : démarrage à froid si historique < joursHistoriqueMin")
    void testDemarrageAFroid() {
        EtatStockCategorie instruments = new EtatStockCategorie(
                "CAT-INST", "Instruments de musique",
                3, 0, 0.5, 0.2, 2.0, 0.0, 3, 0.70
        );

        DecisionReapprovisionnement decision = service.evaluerCategorie(instruments, paramsDefaut);

        assertEquals("DEMARRAGE_A_FROID", decision.getModeCalcul().toString());
        assertEquals(0.0, decision.getStockSecurite(), 0.001);
        assertEquals(5.0, decision.getSeuilCommande(), 0.001);
        assertTrue(decision.isDeclencherCollecte());
        assertEquals(12, decision.getQuantiteACollecter()); // (5 + 10) - 3
        assertTrue(decision.getAnomalies().stream().anyMatch(a -> a.contains("HISTORIQUE_INSUFFISANT")));
    }

    @Test
    @DisplayName("Cas limite 2 & 3 : demande intermittente et délai fortement variable")
    void testDemandeIntermittenteEtDelaiVariable() {
        EtatStockCategorie velos = new EtatStockCategorie(
                "CAT-VELO", "Vélos & Trottinettes",
                0, 0, 1.8, 1.5, 4.0, 2.5, 20, 0.65
        );

        DecisionReapprovisionnement decision = service.evaluerCategorie(velos, paramsDefaut);

        assertEquals("DEMANDE_INTERMITTENTE", decision.getModeCalcul().toString());
        assertTrue(decision.isDeclencherCollecte());
        assertEquals(1.0, decision.getScorePriorite(), 0.001);
        assertTrue(decision.getAnomalies().stream().anyMatch(a -> a.contains("DEMANDE_INTERMITTENTE")));
        assertTrue(decision.getAnomalies().stream().anyMatch(a -> a.contains("DELAI_FORTEMENT_VARIABLE")));
    }

    @Test
    @DisplayName("Plafond anti-surplus : la quantité à collecter respecte stockMax")
    void testPlafondStockMax() {
        ParametresPolitique paramsPlafonnes = new ParametresPolitique(1.65, 15, 7, 5, 10);
        EtatStockCategorie mobilier = new EtatStockCategorie(
                "CAT-MOB", "Mobilier & Chaises",
                8, 2, 4.5, 1.2, 3.0, 0.5, 30, 0.10
        );

        DecisionReapprovisionnement decision = service.evaluerCategorie(mobilier, paramsPlafonnes);

        // Niveau cible plafonné à 15, stock net = 10 => quantité à collecter = 5
        assertTrue(decision.isDeclencherCollecte());
        assertEquals(5, decision.getQuantiteACollecter());
    }

    @Test
    @DisplayName("Priorisation : les catégories à collecter sont triées par urgence décroissante")
    void testTriParPriorite() {
        EtatStockCategorie ok = new EtatStockCategorie("C1", "OK", 30, 0, 2.0, 0.5, 2.0, 0.2, 30, 0.0);
        EtatStockCategorie urgent = new EtatStockCategorie("C2", "Urgent", 0, 0, 4.0, 1.0, 3.0, 0.5, 30, 0.0);
        EtatStockCategorie moyen = new EtatStockCategorie("C3", "Moyen", 10, 0, 4.0, 1.0, 3.0, 0.5, 30, 0.0);

        List<DecisionReapprovisionnement> decisions = service.evaluerToutesCategories(
                Arrays.asList(ok, moyen, urgent), paramsDefaut
        );

        assertEquals("C2", decisions.get(0).getCategorieId());
        assertEquals("C3", decisions.get(1).getCategorieId());
        assertEquals("C1", decisions.get(2).getCategorieId());
    }
}