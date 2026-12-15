package fr.miage.revive.remiseenetat.application.port.in;

import fr.miage.revive.remiseenetat.domain.model.*;
import java.util.List;

public interface GererRemisesEnEtat {

    SelectionReparation generer(
        int budgetEuros,
        List<CoutReparation> couts);

    SelectionReparation trouver(Long id);

    List<SelectionReparation> lister();
}
