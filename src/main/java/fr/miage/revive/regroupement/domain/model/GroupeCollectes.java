package fr.miage.revive.regroupement.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.socle.domain.model.Collecte;
import java.util.List;

public record GroupeCollectes(int numero, List<Collecte> collectes) {

    public GroupeCollectes {
        exiger(numero >= 1, "le numéro de groupe doit être positif");
        obligatoire(collectes, "la liste des collectes du groupe");
        collectes = List.copyOf(collectes);
    }
}