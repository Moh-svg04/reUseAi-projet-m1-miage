package fr.miage.revive.prevision.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.util.List;

/** Résultat pour une catégorie : semaines prévues, méthode utilisée, et évaluation (null si non évaluable). */
public record PrevisionCategorie(Long categorieId, MethodePrevision methode, List<SemainePrevue> semaines, Evaluation evaluation) {

    public PrevisionCategorie {
        obligatoire(categorieId, "la catégorie");
        obligatoire(methode, "la méthode");
        obligatoire(semaines, "les semaines prévues");
        exiger(!semaines.isEmpty(), "une prévision porte sur au moins une semaine");
        semaines = List.copyOf(semaines);
    }
}
