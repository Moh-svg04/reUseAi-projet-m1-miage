package fr.miage.revive.prevision.application.port.in;

import fr.miage.revive.prevision.domain.model.PrevisionCategorie;
import java.util.List;

/** Cas d'utilisation F01 : prévoir la demande d'une zone, catégorie par catégorie, sur les prochaines semaines. */
public interface PrevoirDemande {

    /** Horizon maximal accepté (en semaines). Au-delà, la tendance extrapolée devient peu fiable. */
    int HORIZON_MAX = 12;

    /**
     * @param zoneId zone à prévoir
     * @param horizon nombre de semaines futures, de 1 à {@link #HORIZON_MAX}
     * @return une prévision par catégorie ayant un historique (dans la zone, ou à défaut dans les autres zones),
     *         triée par catégorie ; liste vide s'il n'existe aucun historique du tout
     * @throws fr.miage.revive.socle.domain.exception.RessourceIntrouvableException zone inconnue (→ 404)
     * @throws fr.miage.revive.socle.domain.exception.DonneeInvalideException horizon hors bornes (→ 400)
     */
    List<PrevisionCategorie> prevoir(Long zoneId, int horizon);
}
