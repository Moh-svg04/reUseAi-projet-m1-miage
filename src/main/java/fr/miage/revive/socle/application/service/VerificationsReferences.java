package fr.miage.revive.socle.application.service;

import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;

/** Vérifications communes aux services avant une création : existence des clés étrangères, unicité des références. */
final class VerificationsReferences {

    private VerificationsReferences() {
    }

    static void exister(boolean existe, String typeRessource, Object identifiant) {
        if (!existe) {
            throw new RessourceIntrouvableException(typeRessource, identifiant);
        }
    }

    static void referenceLibre(boolean dejaUtilisee, String reference) {
        if (dejaUtilisee) {
            throw new ConflitException("La référence « " + reference + " » est déjà utilisée");
        }
    }
}
