package fr.miage.revive.appariement.application.port.in;

import fr.miage.revive.appariement.domain.model.Appariement;
import fr.miage.revive.appariement.domain.model.StatutAppariement;
import java.util.List;

/** Cas d'utilisation de F02 : proposer un plan d'appariement lots → besoins, puis le valider ou l'annuler. */
public interface ApparierLots {

    /** Calcule et enregistre un nouveau plan au statut PROPOSE (aucun lot n'est encore modifié). */
    Appariement calculer();

    List<Appariement> lister();

    Appariement trouver(Long id);

    /**
     * VALIDE : les lots passent AFFECTE et les besoins entièrement couverts passent SATISFAIT.
     * ANNULE : rien ne change dans le socle.
     */
    Appariement changerStatut(Long id, StatutAppariement statut);
}
