package fr.miage.revive.regroupement.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.socle.domain.model.Collecte;
import java.util.List;

public record ResultatRegroupement(
        List<GroupeCollectes> groupes,
        List<Collecte> collectesIsolees) {

    public ResultatRegroupement {
        obligatoire(groupes, "la liste des groupes");
        obligatoire(collectesIsolees, "la liste des collectes isolées");
        groupes = List.copyOf(groupes);
        collectesIsolees = List.copyOf(collectesIsolees);
    }
}