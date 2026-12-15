package fr.miage.revive.planification.application.port.out;

import fr.miage.revive.planification.domain.model.HoraireEquipe;
import java.util.Optional;

/** Horaires de travail des équipes (table horaire_equipe de F08). */
public interface HorairesEquipes {

    /** @return les horaires de l'équipe, vide si elle n'a pas de ligne (le service applique alors les horaires par défaut) */
    Optional<HoraireEquipe> horaire(Long equipeId);
}
