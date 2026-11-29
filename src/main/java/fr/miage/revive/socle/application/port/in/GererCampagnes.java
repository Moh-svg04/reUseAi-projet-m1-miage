package fr.miage.revive.socle.application.port.in;

import fr.miage.revive.socle.domain.model.Campagne;
import java.util.List;

public interface GererCampagnes {

    List<Campagne> lister();

    Campagne trouver(Long id);

    /** La campagne à créer a un id null ; renvoie la campagne enregistrée. */
    Campagne creer(Campagne campagne);
}
