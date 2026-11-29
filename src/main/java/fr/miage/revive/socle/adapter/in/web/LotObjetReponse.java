package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.LotObjet;

public record LotObjetReponse(Long id, String reference, Long collecteId, Long categorieId, String titre, String description,
        String etat, int quantite, double poidsKg, double volumeM3, int valeurEstimeeEuros, String statut) {

    static LotObjetReponse depuis(LotObjet l) {
        return new LotObjetReponse(l.id(), l.reference(), l.collecteId(), l.categorieId(), l.titre(), l.description(),
                l.etat().name(), l.quantite(), l.poidsKg(), l.volumeM3(), l.valeurEstimeeEuros(), l.statut().name());
    }
}
