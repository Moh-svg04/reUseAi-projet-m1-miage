package fr.miage.revive.planification.config;

import fr.miage.revive.planification.application.port.in.PlanifierCollectes;
import fr.miage.revive.planification.application.port.out.HorairesEquipes;
import fr.miage.revive.planification.application.port.out.PlanificationRepository;
import fr.miage.revive.planification.application.service.PlanificationService;
import fr.miage.revive.planification.domain.algo.PlanificateurRecherche;
import fr.miage.revive.planification.domain.algo.TempsTrajet;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererEquipes;
import fr.miage.revive.socle.application.port.in.GererTournees;
import java.time.Clock;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/** Assemblage Spring de F08 : le service reçoit les ports d'entrée du socle (déclarés dans SocleConfiguration). */
@Configuration
class PlanificationConfiguration {

    @Bean
    PlanifierCollectes planifierCollectes(GererCollectes collectes, GererEquipes equipes, ConsulterReferentiel referentiel,
            GererTournees tournees, PlanificationRepository plannings, HorairesEquipes horaires) {
        return new PlanificationService(collectes, equipes, referentiel, tournees, plannings, horaires,
                TempsTrajet.volDOiseau(TempsTrajet.VITESSE_PARIS_KMH), PlanificateurRecherche.LIMITE_PAR_DEFAUT,
                Clock.systemDefaultZone());
    }
}
