package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.Zone;

/** Réponses du référentiel (lecture seule). */
public final class ReferentielDtos {

    private ReferentielDtos() {
    }

    public record CategorieReponse(Long id, String code, String libelle) {
        static CategorieReponse depuis(CategorieObjet c) {
            return new CategorieReponse(c.id(), c.code(), c.libelle());
        }
    }

    public record ZoneReponse(Long id, String code, String nom) {
        static ZoneReponse depuis(Zone z) {
            return new ZoneReponse(z.id(), z.code(), z.nom());
        }
    }

    public record DepotReponse(Long id, String reference, String nom, AdresseDto adresse) {
        static DepotReponse depuis(Depot d) {
            return new DepotReponse(d.id(), d.reference(), d.nom(), AdresseDto.depuis(d.adresse()));
        }
    }
}
