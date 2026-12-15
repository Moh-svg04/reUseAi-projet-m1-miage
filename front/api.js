// Client de l'API REST : seul module du front qui connaît les URL du back.
// Front embarqué dans le JAR (http://localhost:8080) : même origine, URL relative.
// Front servi à part (python3 -m http.server 8000 -d front) : on vise le back sur le port 8080 (CORS autorisé).
export const API_URL = location.port === '8000' ? 'http://localhost:8080/api/v1' : '/api/v1';

async function appeler(chemin, options = {}) {
  const reponse = await fetch(`${API_URL}${chemin}`, {
    headers: { 'Content-Type': 'application/json' },
    ...options,
  });
  const corps = await reponse.json().catch(() => null);
  if (!reponse.ok) {
    // erreurs au format problem+json (RFC 9457)
    throw new Error(corps?.detail ?? corps?.title ?? `Erreur HTTP ${reponse.status}`);
  }
  return corps;
}

const filtre = (statut) => (statut ? `?statut=${encodeURIComponent(statut)}` : '');

export const envoyer = (methode, chemin, corps) => appeler(chemin, { method: methode, body: JSON.stringify(corps) });
export const lire = (chemin) => appeler(chemin);

// ---------- technique ----------
export const info = () => appeler('/info');

// ---------- socle commun ----------
export const categories = () => appeler('/categories');
export const zones = () => appeler('/zones');
export const depots = () => appeler('/depots');
export const campagnes = () => appeler('/campagnes');
export const collectes = (statut) => appeler(`/collectes${filtre(statut)}`);
export const lotsDeCollecte = (collecteId) => appeler(`/collectes/${collecteId}/lots`);
export const lots = (statut) => appeler(`/lots${filtre(statut)}`);
export const associations = () => appeler('/associations');
export const besoins = (statut) => appeler(`/besoins${filtre(statut)}`);
export const vehicules = (disponiblesSeulement = false) => appeler(`/vehicules?disponible=${disponiblesSeulement}`);
export const equipes = () => appeler('/equipes');
export const tournees = () => appeler('/tournees');
export const changerStatut = (ressource, id, statut) => envoyer('PATCH', `/${ressource}/${id}/statut`, { statut });

// ---------- features ----------
// Chaque feature ajoute ici SES fonctions d'appel, dans un bloc commenté « Fnn », par exemple :
// export const regroupements = (parametres) => envoyer('POST', '/regroupements', parametres);

// F01 — Prévision de la demande par zone (responsable : Mohamed GUEYE)
export const previsions = (zoneId, horizon) =>
  appeler(`/previsions?zoneId=${encodeURIComponent(zoneId)}&horizon=${encodeURIComponent(horizon)}`);

// F02 — Correspondance objets / besoins (algorithme hongrois)
export const appariements = () => appeler('/appariements');
export const appariement = (id) => appeler(`/appariements/${id}`);
export const calculerAppariement = () => envoyer('POST', '/appariements');
export const changerStatutAppariement = (id, statut) => envoyer('PATCH', `/appariements/${id}/statut`, { statut });

// F04 — plus court itinéraire (Dijkstra / A*)
export const lieuxItineraire = () => appeler('/itineraires/lieux');
export const reseauRoutier = () => appeler('/itineraires/reseau');
export const itineraire = (depart, arrivee, critere, algorithme) =>
  appeler(`/itineraires?${new URLSearchParams({ depart, arrivee, critere, algorithme })}`);

// F05 - Chargement des vehicules
export const genererChargement = (donnees) =>
    envoyer('POST', '/chargements', donnees);

export const listerChargements = () =>
    lire('/chargements');

export const trouverChargement = (id) =>
    lire(`/chargements/${id}`);

// F06 — Optimisation d'une tournée multi-étapes (plus proche voisin + 2-opt)
export const optimisationsTournee = () => appeler('/optimisations-tournee');
export const optimisationTournee = (id) => appeler(`/optimisations-tournee/${id}`);
export const optimiserTournee = (tourneeId) => envoyer('POST', '/optimisations-tournee', { tourneeId });
export const creerTourneesExemple = () => envoyer('POST', '/optimisations-tournee/tournees-exemple');
export const tournee = (id) => appeler(`/tournees/${id}`);

// F08 — Planification des collectes avec créneaux horaires (responsable : Mohamed GUEYE)
export const planifications = () => appeler('/planifications');
export const planification = (id) => appeler(`/planifications/${id}`);
export const planifier = (jour, methode = 'RECHERCHE') =>
  envoyer('POST', `/planifications?${new URLSearchParams({ jour, methode })}`);
export const comparerPlanifications = (jour) => appeler(`/planifications/comparaison?${new URLSearchParams({ jour })}`);
export const changerStatutPlanification = (id, statut) => envoyer('PATCH', `/planifications/${id}/statut`, { statut });

// F07 — Affectation des collectes aux équipes (responsable : Sarah METREF)
export const joursAffectation = () => appeler('/affectations-equipes/jours');
export const affecterCollectes = (jour, methode = 'FLOT') =>
  appeler(`/affectations-equipes?${new URLSearchParams({ jour, methode })}`);
export const comparerAffectations = (jour) => appeler(`/affectations-equipes/comparaison?${new URLSearchParams({ jour })}`);
