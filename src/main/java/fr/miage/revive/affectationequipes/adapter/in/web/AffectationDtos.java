package fr.miage.revive.affectationequipes.adapter.in.web;

import fr.miage.revive.affectationequipes.domain.model.AffectationDuJour;
import fr.miage.revive.affectationequipes.domain.model.EquipeCandidate;
import fr.miage.revive.affectationequipes.domain.model.LigneAffectation;
import fr.miage.revive.affectationequipes.domain.model.ResultatAffectation;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;

/** Réponses de l'API F07. Coûts en euros et distances en km, arrondis pour l'affichage. */
public final class AffectationDtos {

    private AffectationDtos() {
    }

    private static double arrondi(double valeur) {
        return Math.round(valeur * 100) / 100.0;
    }

    public record CompetenceReponse(String code, String libelle) {
    }

    private static List<CompetenceReponse> competences(java.util.Set<String> codes, Map<String, String> libelles) {
        return new TreeSet<>(codes).stream().map(c -> new CompetenceReponse(c, libelles.getOrDefault(c, c))).toList();
    }

    public record EquipeReponse(String reference, String nom, int effectif, int capacite, int collectesConfiees,
            double coutEuros, List<CompetenceReponse> competences, double latitudeDepot, double longitudeDepot) {
    }

    public record LigneReponse(String collecte, String adresse, double latitude, double longitude,
            List<CompetenceReponse> competencesRequises, int dureeServiceMin, String equipe, String nomEquipe,
            double coutEuros, double distanceKm, String raison) {
    }

    public record AffectationReponse(LocalDate jour, String methode, int nombreCollectes, int collectesAffectees,
            int collectesSansEquipe, double coutTotalEuros, int iterations, boolean distancesEstimees,
            List<EquipeReponse> equipes, List<LigneReponse> lignes) {

        static AffectationReponse depuis(AffectationDuJour a) {
            ResultatAffectation r = a.resultat();
            Map<String, String> libelles = a.libellesCompetences();
            List<EquipeReponse> equipes = a.equipes().stream().map(e -> new EquipeReponse(e.reference(), e.nom(),
                    e.effectif(), e.capacite(), r.charge(e), arrondi(coutDe(r, e)), competences(e.competences(), libelles),
                    e.depot().latitude(), e.depot().longitude())).toList();
            List<LigneReponse> lignes = r.lignes().stream().map(l -> ligne(a, l, libelles)).toList();
            return new AffectationReponse(a.jour(), r.methode().name(), r.lignes().size(), r.nombreAffectees(),
                    r.nombreNonAffectees(), arrondi(r.coutTotal()), r.iterations(), a.distancesEstimees(), equipes, lignes);
        }

        private static double coutDe(ResultatAffectation r, EquipeCandidate e) {
            return r.lignes().stream().filter(l -> l.equipe().filter(e::equals).isPresent())
                    .mapToDouble(LigneAffectation::coutEuros).sum();
        }

        private static LigneReponse ligne(AffectationDuJour a, LigneAffectation l, Map<String, String> libelles) {
            var c = l.collecte();
            return new LigneReponse(c.reference(), c.adresse(), c.position().latitude(), c.position().longitude(),
                    competences(c.competencesRequises(), libelles), c.dureeServiceMin(),
                    l.equipe().map(EquipeCandidate::reference).orElse(null),
                    l.equipe().map(EquipeCandidate::nom).orElse(null), arrondi(l.coutEuros()),
                    l.equipe().map(e -> arrondi(a.distanceKm(c, e))).orElse(0.0), l.raison());
        }
    }

    public record ComparaisonReponse(LocalDate jour, AffectationReponse flot, AffectationReponse glouton,
            int collectesEnPlus, double economieEuros) {
    }

    public record JourReponse(LocalDate jour, int nombreCollectes) {
    }
}
