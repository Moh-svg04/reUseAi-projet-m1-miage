package fr.miage.revive.itineraire.config;

import fr.miage.revive.itineraire.application.port.in.CalculerItineraire;
import fr.miage.revive.itineraire.application.port.out.ReseauRoutierRepository;
import fr.miage.revive.itineraire.application.service.ItineraireService;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/** Assemblage Spring de F04 : le service reçoit les ports d'entrée du socle et son propre port de sortie. */
@Configuration
class ItineraireConfiguration {

    @Bean
    CalculerItineraire calculerItineraire(ConsulterReferentiel referentiel, GererCollectes collectes,
            GererAssociations associations, ReseauRoutierRepository reseau) {
        return new ItineraireService(referentiel, collectes, associations, reseau);
    }
}
