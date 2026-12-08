package fr.miage.revive.optimisationtournee.application.port.in;

import fr.miage.revive.optimisationtournee.domain.model.OptimisationTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import java.util.List;

/** Cas d'utilisation de F06 : optimiser l'ordre de passage d'une tournée existante. */
public interface OptimiserTournees {

    /**
     * Crée une tournée optimisée (origine « F06 »), passe l'ancienne à ANNULEE et enregistre l'historique.
     * @throws fr.miage.revive.socle.domain.exception.RessourceIntrouvableException tournée inconnue (404)
     * @throws fr.miage.revive.socle.domain.exception.ConflitException tournée en cours, terminée ou annulée,
     *         ou une seule adresse : rien à optimiser (409)
     */
    OptimisationTournee optimiser(Long tourneeId);

    List<OptimisationTournee> lister();

    OptimisationTournee trouver(Long id);

    /**
     * Données de test : jusqu'à 3 tournées « brouillon » de 5 collectes à planifier, mélangées toujours de la même
     * façon (démo reproductible).
     * @throws fr.miage.revive.socle.domain.exception.ConflitException moins de 2 collectes à planifier (409)
     */
    List<Tournee> creerTourneesExemple();
}
