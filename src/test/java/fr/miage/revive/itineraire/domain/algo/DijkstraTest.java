package fr.miage.revive.itineraire.domain.algo;

class DijkstraTest extends PlusCourtCheminContratTest {

    @Override
    PlusCourtChemin algorithme() {
        return new Dijkstra();
    }
}
