package fr.miage.revive.socle.application.port.in;

import fr.miage.revive.socle.domain.model.Equipe;
import java.util.List;

public interface GererEquipes {

    List<Equipe> lister();

    Equipe trouver(Long id);

    Equipe creer(Equipe equipe);
}
