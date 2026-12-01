package fr.miage.revive.chargement.config;

import fr.miage.revive.chargement.application.port.in.GererChargements;
import fr.miage.revive.chargement.application.port.out.ChargementRepository;
import fr.miage.revive.chargement.application.service.ChargementService;
import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import fr.miage.revive.socle.application.port.in.GererVehicules;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class ChargementConfiguration {

    @Bean
    GererChargements gererChargements(
            ChargementRepository repository,
            GererLotsObjets lots,
            GererVehicules vehicules) {

        return new ChargementService(
                repository, lots, vehicules);
    }
}
