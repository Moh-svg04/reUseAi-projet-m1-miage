package fr.miage.revive.affectationequipes.domain.model;

import java.time.LocalDate;

/** Jour qui a des collectes à planifier (proposé dans la liste de l'écran). */
public record JourAAffecter(LocalDate jour, int nombreCollectes) {
}
