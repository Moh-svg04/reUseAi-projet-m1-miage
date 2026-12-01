package fr.miage.revive.prevision.adapter.in.web;

import fr.miage.revive.prevision.domain.model.SemainePrevue;
import java.time.LocalDate;

public record SemainePrevueReponse(LocalDate lundi, double quantite) {

    static SemainePrevueReponse depuis(SemainePrevue semaine) {
        return new SemainePrevueReponse(semaine.lundi(), semaine.quantite());
    }
}
