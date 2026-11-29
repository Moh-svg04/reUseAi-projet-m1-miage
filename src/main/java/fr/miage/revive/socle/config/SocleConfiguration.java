package fr.miage.revive.socle.config;

import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererBesoins;
import fr.miage.revive.socle.application.port.in.GererCampagnes;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererEquipes;
import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import fr.miage.revive.socle.application.port.in.GererTournees;
import fr.miage.revive.socle.application.port.in.GererVehicules;
import fr.miage.revive.socle.application.port.out.AssociationRepository;
import fr.miage.revive.socle.application.port.out.BesoinRepository;
import fr.miage.revive.socle.application.port.out.CampagneRepository;
import fr.miage.revive.socle.application.port.out.CollecteRepository;
import fr.miage.revive.socle.application.port.out.EquipeRepository;
import fr.miage.revive.socle.application.port.out.LotObjetRepository;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.application.port.out.TourneeRepository;
import fr.miage.revive.socle.application.port.out.VehiculeRepository;
import fr.miage.revive.socle.application.service.AssociationService;
import fr.miage.revive.socle.application.service.BesoinService;
import fr.miage.revive.socle.application.service.CampagneService;
import fr.miage.revive.socle.application.service.CollecteService;
import fr.miage.revive.socle.application.service.EquipeService;
import fr.miage.revive.socle.application.service.LotObjetService;
import fr.miage.revive.socle.application.service.ReferentielService;
import fr.miage.revive.socle.application.service.TourneeService;
import fr.miage.revive.socle.application.service.VehiculeService;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Assemblage Spring de l'hexagone du socle : les services (sans Spring) sont exposés comme beans
 * sous le type de leur port d'entrée. Les features injectent ces ports, jamais les services ni les adaptateurs.
 */
@Configuration
class SocleConfiguration {

    @Bean
    ConsulterReferentiel consulterReferentiel(ReferentielRepository referentiel) {
        return new ReferentielService(referentiel);
    }

    @Bean
    GererCampagnes gererCampagnes(CampagneRepository campagnes) {
        return new CampagneService(campagnes);
    }

    @Bean
    GererCollectes gererCollectes(CollecteRepository collectes, CampagneRepository campagnes, ReferentielRepository referentiel) {
        return new CollecteService(collectes, campagnes, referentiel);
    }

    @Bean
    GererLotsObjets gererLotsObjets(LotObjetRepository lots, CollecteRepository collectes, ReferentielRepository referentiel) {
        return new LotObjetService(lots, collectes, referentiel);
    }

    @Bean
    GererAssociations gererAssociations(AssociationRepository associations, ReferentielRepository referentiel) {
        return new AssociationService(associations, referentiel);
    }

    @Bean
    GererBesoins gererBesoins(BesoinRepository besoins, AssociationRepository associations, ReferentielRepository referentiel) {
        return new BesoinService(besoins, associations, referentiel);
    }

    @Bean
    GererVehicules gererVehicules(VehiculeRepository vehicules, ReferentielRepository referentiel) {
        return new VehiculeService(vehicules, referentiel);
    }

    @Bean
    GererEquipes gererEquipes(EquipeRepository equipes, ReferentielRepository referentiel) {
        return new EquipeService(equipes, referentiel);
    }

    @Bean
    GererTournees gererTournees(TourneeRepository tournees, CollecteRepository collectes, VehiculeRepository vehicules,
            EquipeRepository equipes, ReferentielRepository referentiel) {
        return new TourneeService(tournees, collectes, vehicules, equipes, referentiel);
    }
}
