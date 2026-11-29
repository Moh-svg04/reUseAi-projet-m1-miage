package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

/** Nomenclature commune des catégories d'objets (MOBILIER, INFORMATIQUE…). */
public record CategorieObjet(Long id, String code, String libelle) {

    public CategorieObjet {
        code = texteObligatoire(code, "le code de catégorie");
        libelle = texteObligatoire(libelle, "le libellé de catégorie");
    }
}
