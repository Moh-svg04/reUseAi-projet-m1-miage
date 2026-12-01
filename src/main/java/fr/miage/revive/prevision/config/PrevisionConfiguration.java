package fr.miage.revive.prevision.config;

import fr.miage.revive.prevision.application.port.in.PrevoirDemande;
import fr.miage.revive.prevision.application.service.PrevisionService;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererBesoins;
import java.time.Clock;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/** Assemblage Spring de F01 : le service reçoit les ports d'entrée du socle (déclarés dans SocleConfiguration). */
@Configuration
class PrevisionConfiguration {

    @Bean
    PrevoirDemande prevoirDemande(GererBesoins besoins, GererAssociations associations, ConsulterReferentiel referentiel) {
        return new PrevisionService(besoins, associations, referentiel, Clock.systemDefaultZone());
    }
}
