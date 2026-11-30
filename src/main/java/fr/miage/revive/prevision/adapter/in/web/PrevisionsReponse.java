package fr.miage.revive.prevision.adapter.in.web;

import java.util.List;

public record PrevisionsReponse(Long zoneId, int horizon, List<PrevisionCategorieReponse> previsions) {
}
