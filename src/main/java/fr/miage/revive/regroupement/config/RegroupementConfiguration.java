package fr.miage.revive.regroupement.config;

import fr.miage.revive.regroupement.application.service.RegroupementService;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
class RegroupementConfiguration {

    @Bean
    RegroupementService regroupementService(GererCollectes gererCollectes) {
        return new RegroupementService(gererCollectes);
    }
}