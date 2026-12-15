package fr.miage.revive.appariement.domain.algo;

/**
 * Les tests de l'algorithme hongrois de Camilia : ils échouent tant que {@link AlgorithmeHongrois#resoudre}
 * n'est pas écrit, et passent quand il trouve toujours l'optimum.
 */
class AlgorithmeHongroisTest extends AlgorithmeAffectationContratTest {

    @Override
    protected AlgorithmeAffectation algorithme() {
        return new AlgorithmeHongrois();
    }
}
