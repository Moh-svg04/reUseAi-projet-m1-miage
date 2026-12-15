package fr.miage.revive.remiseenetat.application.port.out;

import fr.miage.revive.remiseenetat.domain.model.*;
import java.util.List;
import java.util.Optional;

public interface SelectionReparationRepository {

    SelectionReparation sauvegarder(SelectionReparation selection);

    Optional<SelectionReparation> trouver(Long id);

    List<SelectionReparation> lister();

    void sauvegarderCout(CoutReparation cout);
}
