package fr.miage.revive.appariement.config;

import fr.miage.revive.appariement.application.port.in.ApparierLots;
import fr.miage.revive.appariement.application.port.out.AppariementRepository;
import fr.miage.revive.appariement.application.service.AppariementService;
import fr.miage.revive.appariement.domain.algo.AlgorithmeHongrois;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererBesoins;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import java.time.Clock;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/** Assemblage Spring de F02 : le service reçoit les ports d'entrée du socle (déclarés dans SocleConfiguration). */
@Configuration
class AppariementConfiguration {

    @Bean
    ApparierLots apparierLots(GererLotsObjets lots, GererBesoins besoins, GererAssociations associations,
            GererCollectes collectes, AppariementRepository appariements) {
        return new AppariementService(lots, besoins, associations, collectes, appariements,
                new AlgorithmeHongrois(), Clock.systemDefaultZone());
    }
}
