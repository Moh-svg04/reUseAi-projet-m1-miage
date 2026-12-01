package fr.miage.revive.appariement.domain.algo;

/** Vérifie la référence elle-même sur les cas connus du contrat (exemple de la fiche, cas limites). */
class RechercheExhaustiveTest extends AlgorithmeAffectationContratTest {

    @Override
    protected AlgorithmeAffectation algorithme() {
        return new RechercheExhaustive();
    }
}
