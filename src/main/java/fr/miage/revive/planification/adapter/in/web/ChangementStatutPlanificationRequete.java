package fr.miage.revive.planification.adapter.in.web;

import jakarta.validation.constraints.NotBlank;

/** Corps de PATCH /api/v1/planifications/{id}/statut : {"statut": "VALIDE"} ou {"statut": "ANNULE"}. */
public record ChangementStatutPlanificationRequete(@NotBlank String statut) {
}
