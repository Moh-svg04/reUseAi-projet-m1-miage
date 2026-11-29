package fr.miage.revive.socle.application.port.in;

import fr.miage.revive.socle.domain.model.Association;
import java.util.List;

public interface GererAssociations {

    List<Association> lister();

    Association trouver(Long id);

    Association creer(Association association);
}
