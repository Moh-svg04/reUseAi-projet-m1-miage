package fr.miage.revive.itineraire.domain.algo;

class AEtoileTest extends PlusCourtCheminContratTest {

    @Override
    PlusCourtChemin algorithme() {
        return new AEtoile();
    }
}
