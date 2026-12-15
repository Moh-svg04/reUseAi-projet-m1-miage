package fr.miage.revive.reapprovisionnement.controller;

import fr.miage.revive.reapprovisionnement.model.DecisionReapprovisionnement;
import fr.miage.revive.reapprovisionnement.model.EtatStockCategorie;
import fr.miage.revive.reapprovisionnement.model.MetriquesEvaluation;
import fr.miage.revive.reapprovisionnement.model.ParametresPolitique;
import fr.miage.revive.reapprovisionnement.service.ReapprovisionnementService;
import fr.miage.revive.reapprovisionnement.service.SimulateurEvaluationService;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/f09")
@CrossOrigin(origins = "*")
public class ReapprovisionnementController {

    private final ReapprovisionnementService reapproService;
    private final SimulateurEvaluationService simulateurService;

    public ReapprovisionnementController(
            ReapprovisionnementService reapproService,
            SimulateurEvaluationService simulateurService) {
        this.reapproService = reapproService;
        this.simulateurService = simulateurService;
    }

    /**
     * Jeu de données de démonstration couvrant le cas nominal et les 4 cas limites.
     */
    @GetMapping("/demo")
    public Map<String, Object> chargerDemo() {
        List<CategorieDTO> categoriesDemo = Arrays.asList(
                new CategorieDTO("CAT-MOB", "Mobilier & Chaises", 8, 2, 4.5, 1.2, 3.0, 0.5, 30, 0.10),
                new CategorieDTO("CAT-ELEC", "Petit Électroménager", 25, 5, 3.0, 0.8, 2.0, 0.3, 45, 0.05),
                new CategorieDTO("CAT-VELO", "Vélos & Trottinettes", -2, 0, 1.8, 1.5, 4.0, 2.5, 20, 0.65),
                new CategorieDTO("CAT-INST", "Instruments de musique", 3, 0, 0.5, 0.2, 2.0, 0.0, 3, 0.70)
        );

        ParametresDTO paramsDemo = new ParametresDTO(1.65, 50, 7, 5, 10);
        List<EtatStockCategorie> entites = categoriesDemo.stream()
                .map(CategorieDTO::toEntity)
                .collect(Collectors.toList());

        List<DecisionReapprovisionnement> decisions =
                reapproService.evaluerToutesCategories(entites, paramsDemo.toEntity());

        Map<String, Object> reponse = new HashMap<>();
        reponse.put("parametres", paramsDemo);
        reponse.put("categories", categoriesDemo);
        reponse.put("decisions", decisions);
        return reponse;
    }

    /**
     * Évalue une liste de catégories selon les paramètres choisis dans l'interface.
     */
    @PostMapping("/evaluer")
    public List<DecisionReapprovisionnement> evaluer(@RequestBody EvaluationRequestDTO request) {
        ParametresPolitique params = (request.parametres != null)
                ? request.parametres.toEntity()
                : ParametresPolitique.parDefaut();

        List<EtatStockCategorie> categories = request.categories.stream()
                .map(CategorieDTO::toEntity)
                .collect(Collectors.toList());

        return reapproService.evaluerToutesCategories(categories, params);
    }

    /**
     * Lance la simulation sur 30 jours pour calculer les 4 métriques de performance.
     */
    @PostMapping("/simuler")
    public MetriquesEvaluation simuler(@RequestBody SimulationRequestDTO request) {
        ParametresPolitique params = (request.parametres != null)
                ? request.parametres.toEntity()
                : ParametresPolitique.parDefaut();

        return simulateurService.simulerSurHistorique(
                request.etatInitial.toEntity(),
                request.demandesJournalieres,
                params
        );
    }

    // --- DTOs pour la désérialisation JSON ---

    public static class EvaluationRequestDTO {
        private List<CategorieDTO> categories;
        private ParametresDTO parametres;

        public EvaluationRequestDTO() {}

        public List<CategorieDTO> getCategories() { return categories; }
        public void setCategories(List<CategorieDTO> categories) { this.categories = categories; }
        public ParametresDTO getParametres() { return parametres; }
        public void setParametres(ParametresDTO parametres) { this.parametres = parametres; }
    }

    public static class SimulationRequestDTO {
        private CategorieDTO etatInitial;
        private List<Integer> demandesJournalieres;
        private ParametresDTO parametres;

        public SimulationRequestDTO() {}

        public CategorieDTO getEtatInitial() { return etatInitial; }
        public void setEtatInitial(CategorieDTO etatInitial) { this.etatInitial = etatInitial; }
        public List<Integer> getDemandesJournalieres() { return demandesJournalieres; }
        public void setDemandesJournalieres(List<Integer> demandesJournalieres) { this.demandesJournalieres = demandesJournalieres; }
        public ParametresDTO getParametres() { return parametres; }
        public void setParametres(ParametresDTO parametres) { this.parametres = parametres; }
    }

    public static class ParametresDTO {
        private double coefficientServiceZ = 1.65;
        private Integer stockMax = 50;
        private int joursHistoriqueMin = 7;
        private int seuilDefautSansHistorique = 5;
        private int quantiteDefautSansHistorique = 10;

        public ParametresDTO() {}

        public ParametresDTO(double z, Integer stockMax, int jMin, int seuilDef, int qteDef) {
            this.coefficientServiceZ = z;
            this.stockMax = stockMax;
            this.joursHistoriqueMin = jMin;
            this.seuilDefautSansHistorique = seuilDef;
            this.quantiteDefautSansHistorique = qteDef;
        }

        public double getCoefficientServiceZ() { return coefficientServiceZ; }
        public void setCoefficientServiceZ(double coefficientServiceZ) { this.coefficientServiceZ = coefficientServiceZ; }
        public Integer getStockMax() { return stockMax; }
        public void setStockMax(Integer stockMax) { this.stockMax = stockMax; }
        public int getJoursHistoriqueMin() { return joursHistoriqueMin; }
        public void setJoursHistoriqueMin(int joursHistoriqueMin) { this.joursHistoriqueMin = joursHistoriqueMin; }
        public int getSeuilDefautSansHistorique() { return seuilDefautSansHistorique; }
        public void setSeuilDefautSansHistorique(int seuilDefautSansHistorique) { this.seuilDefautSansHistorique = seuilDefautSansHistorique; }
        public int getQuantiteDefautSansHistorique() { return quantiteDefautSansHistorique; }
        public void setQuantiteDefautSansHistorique(int quantiteDefautSansHistorique) { this.quantiteDefautSansHistorique = quantiteDefautSansHistorique; }

        public ParametresPolitique toEntity() {
            return new ParametresPolitique(
                    coefficientServiceZ, stockMax, joursHistoriqueMin,
                    seuilDefautSansHistorique, quantiteDefautSansHistorique
            );
        }
    }

    public static class CategorieDTO {
        private String categorieId;
        private String nomCategorie;
        private int stockPhysique;
        private int stockEnTransit;
        private double demandeMoyenneJour;
        private double ecartTypeDemande;
        private double delaiCollecteJours;
        private double ecartTypeDelai;
        private int joursHistorique;
        private double proportionJoursSansDemande;

        public CategorieDTO() {}

        public CategorieDTO(String id, String nom, int sPhys, int sTrans, double dMoy,
                            double sigD, double lMoy, double sigL, int jHist, double pZero) {
            this.categorieId = id;
            this.nomCategorie = nom;
            this.stockPhysique = sPhys;
            this.stockEnTransit = sTrans;
            this.demandeMoyenneJour = dMoy;
            this.ecartTypeDemande = sigD;
            this.delaiCollecteJours = lMoy;
            this.ecartTypeDelai = sigL;
            this.joursHistorique = jHist;
            this.proportionJoursSansDemande = pZero;
        }

        public String getCategorieId() { return categorieId; }
        public void setCategorieId(String categorieId) { this.categorieId = categorieId; }
        public String getNomCategorie() { return nomCategorie; }
        public void setNomCategorie(String nomCategorie) { this.nomCategorie = nomCategorie; }
        public int getStockPhysique() { return stockPhysique; }
        public void setStockPhysique(int stockPhysique) { this.stockPhysique = stockPhysique; }
        public int getStockEnTransit() { return stockEnTransit; }
        public void setStockEnTransit(int stockEnTransit) { this.stockEnTransit = stockEnTransit; }
        public double getDemandeMoyenneJour() { return demandeMoyenneJour; }
        public void setDemandeMoyenneJour(double demandeMoyenneJour) { this.demandeMoyenneJour = demandeMoyenneJour; }
        public double getEcartTypeDemande() { return ecartTypeDemande; }
        public void setEcartTypeDemande(double ecartTypeDemande) { this.ecartTypeDemande = ecartTypeDemande; }
        public double getDelaiCollecteJours() { return delaiCollecteJours; }
        public void setDelaiCollecteJours(double delaiCollecteJours) { this.delaiCollecteJours = delaiCollecteJours; }
        public double getEcartTypeDelai() { return ecartTypeDelai; }
        public void setEcartTypeDelai(double ecartTypeDelai) { this.ecartTypeDelai = ecartTypeDelai; }
        public int getJoursHistorique() { return joursHistorique; }
        public void setJoursHistorique(int joursHistorique) { this.joursHistorique = joursHistorique; }
        public double getProportionJoursSansDemande() { return proportionJoursSansDemande; }
        public void setProportionJoursSansDemande(double proportionJoursSansDemande) { this.proportionJoursSansDemande = proportionJoursSansDemande; }

        public EtatStockCategorie toEntity() {
            return new EtatStockCategorie(
                    categorieId, nomCategorie, stockPhysique, stockEnTransit,
                    demandeMoyenneJour, ecartTypeDemande, delaiCollecteJours,
                    ecartTypeDelai, joursHistorique, proportionJoursSansDemande
            );
        }
    }}