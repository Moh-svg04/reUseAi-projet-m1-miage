package fr.miage.revive.optimisationtournee.config;

import fr.miage.revive.optimisationtournee.application.port.in.OptimiserTournees;
import fr.miage.revive.optimisationtournee.application.port.out.OptimisationTourneeRepository;
import fr.miage.revive.optimisationtournee.application.port.out.TrajetsRoutiers;
import fr.miage.revive.optimisationtournee.application.service.OptimisationTourneeService;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererTournees;
import java.time.Clock;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/** Assemblage Spring de F06 : les ports du socle viennent de SocleConfiguration, la route de F04 par TrajetsRoutiers. */
@Configuration
class OptimisationTourneeConfiguration {

    @Bean
    OptimiserTournees optimiserTournees(GererTournees tournees, GererCollectes collectes, ConsulterReferentiel referentiel,
            OptimisationTourneeRepository optimisations, TrajetsRoutiers routes) {
        return new OptimisationTourneeService(tournees, collectes, referentiel, optimisations, routes,
                Clock.systemDefaultZone());
    }
}
