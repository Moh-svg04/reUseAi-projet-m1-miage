package fr.miage.revive.affectationequipes.domain.algo;

/** Méthodes disponibles, choisies par l'utilisateur (paramètre {@code methode} de l'API). */
public enum MethodeAffectation {

    FLOT(new AffectationParFlot()),
    GLOUTON(new AffectationGloutonne());

    private final StrategieAffectation strategie;

    MethodeAffectation(StrategieAffectation strategie) {
        this.strategie = strategie;
    }

    public StrategieAffectation strategie() {
        return strategie;
    }
}
