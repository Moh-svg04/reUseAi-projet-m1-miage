package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

/**
 * ENTITÉ PIVOT de Revive : un lot d'objets homogènes (même catégorie, même état) proposé lors d'une collecte.
 * Toutes les features s'y rattachent : on le collecte, on le charge, on le stocke, on le répare, on l'affecte.
 * Le poids et le volume sont ceux du lot entier ; la valeur est en euros entiers.
 */
public record LotObjet(
        Long id,
        String reference,
        Long collecteId,
        Long categorieId,
        String titre,
        String description,
        EtatObjet etat,
        int quantite,
        double poidsKg,
        double volumeM3,
        int valeurEstimeeEuros,
        StatutLot statut) {

    public LotObjet {
        reference = texteObligatoire(reference, "la référence du lot");
        obligatoire(collecteId, "la collecte");
        obligatoire(categorieId, "la catégorie");
        titre = texteObligatoire(titre, "le titre");
        obligatoire(etat, "l'état");
        obligatoire(statut, "le statut du lot");
        exiger(quantite > 0, "la quantité doit être strictement positive");
        exiger(poidsKg > 0, "le poids doit être strictement positif");
        exiger(volumeM3 > 0, "le volume doit être strictement positif");
        exiger(valeurEstimeeEuros >= 0, "la valeur estimée ne peut pas être négative");
    }

    public LotObjet avecStatut(StatutLot nouveauStatut) {
        return new LotObjet(id, reference, collecteId, categorieId, titre, description, etat, quantite, poidsKg, volumeM3,
                valeurEstimeeEuros, nouveauStatut);
    }
}
