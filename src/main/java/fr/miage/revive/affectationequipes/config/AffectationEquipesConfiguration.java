package fr.miage.revive.affectationequipes.config;

import fr.miage.revive.affectationequipes.application.port.in.AffecterCollectes;
import fr.miage.revive.affectationequipes.application.port.out.DistancesRoutieres;
import fr.miage.revive.affectationequipes.application.port.out.DonneesAffectation;
import fr.miage.revive.affectationequipes.application.service.AffectationEquipesService;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererEquipes;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/** Assemblage Spring de F07 : ports du socle, tables de F07, et distances routières de F04. */
@Configuration
class AffectationEquipesConfiguration {

    @Bean
    AffecterCollectes affecterCollectes(GererCollectes collectes, GererEquipes equipes, ConsulterReferentiel referentiel,
            DonneesAffectation donnees, DistancesRoutieres routes) {
        return new AffectationEquipesService(collectes, equipes, referentiel, donnees, routes);
    }
}
