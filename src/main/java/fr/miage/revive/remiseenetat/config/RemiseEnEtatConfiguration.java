package fr.miage.revive.remiseenetat.config;

import fr.miage.revive.remiseenetat.application.port.in.GererRemisesEnEtat;
import fr.miage.revive.remiseenetat.application.port.out.SelectionReparationRepository;
import fr.miage.revive.remiseenetat.application.service.RemiseEnEtatService;
import fr.miage.revive.socle.application.port.in.GererLotsObjets;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class RemiseEnEtatConfiguration {

    @Bean
    GererRemisesEnEtat gererRemisesEnEtat(
            SelectionReparationRepository repository,
            GererLotsObjets lots) {

        return new RemiseEnEtatService(repository, lots);
    }
}
