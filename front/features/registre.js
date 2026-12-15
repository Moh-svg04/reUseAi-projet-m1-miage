// Registre des 15 features : c'est le SEUL fichier partagé à modifier pour brancher un écran de feature.
//
// Pour brancher la feature Fnn :
//   1. créer front/features/fnn-<nom>.js qui exporte : export async function afficher(conteneur) { ... }
//   2. ci-dessous, dans l'entrée Fnn : renseigner responsable, et remplacer « ecran: null »
//      par « ecran: () => import('./fnn-<nom>.js') »
// L'écran n'appelle le back que via ../api.js (ajouter ses fonctions dans le bloc « features » d'api.js).

export const FEATURES = [
  { id: 'F01', nom: 'Prévision de la demande par zone', algorithme: 'Régression / séries temporelles', responsable: 'Mohamed GUEYE', ecran: () => import('./f01-prevision.js') },
  { id: 'F02', nom: 'Correspondance entre objets disponibles et demandes', algorithme: 'Algorithme hongrois', responsable: 'Camilia SABA', ecran: () => import('./f02-appariement.js') },
  { id: 'F03', nom: 'Regroupement géographique des collectes', algorithme: 'DBSCAN', responsable: 'Jorys Kancel', ecran: () => import('./f03-regroupement.js') },
  { id: 'F04', nom: 'Calcul du plus court itinéraire entre deux lieux', algorithme: 'Dijkstra / A*', responsable: 'Sarah METREF', ecran: () => import('./f04-itineraire.js') },
  { id: 'F05', nom: 'Répartition des objets dans les véhicules', algorithme: 'First Fit Decreasing', responsable: 'Salekha FALL', ecran: () => import('./f05-chargement.js') },
  { id: 'F06', nom: "Optimisation d'une tournée multi-étapes", algorithme: 'Heuristique + 2-opt', responsable: 'Camilia SABA', ecran: () => import('./f06-optimisationtournee.js') },
  { id: 'F07', nom: 'Affectation des collectes aux équipes', algorithme: 'Flot de coût minimum', responsable: 'Sarah METREF', ecran: () => import('./f07-affectationequipes.js') },
  { id: 'F08', nom: 'Planification des collectes avec créneaux horaires', algorithme: 'Programmation par contraintes', responsable: 'Mohamed GUEYE', ecran: () => import('./f08-planification.js') },
  { id: 'F09', nom: 'Réapprovisionnement intelligent du stock', algorithme: 'Politique à seuil', responsable: 'Jorys Kancel', ecran: () => import('./f09-reapprovisionnement.js') },
  { id: 'F10', nom: 'Priorisation des objets à remettre en état', algorithme: 'Sac à dos 0/1 (programmation dynamique)', responsable: 'Salekha', ecran: () => import('./f10-remiseenetat.js') },
  { id: 'F11', nom: 'Replanification après un imprévu', algorithme: 'Insertion au moindre surcoût', responsable: '', ecran: null },
  { id: 'F12', nom: "Détection des annonces d'objets en double", algorithme: 'TF-IDF + similarité cosinus', responsable: '', ecran: null },
  { id: 'F13', nom: 'Allocation équitable des objets rares', algorithme: 'Flot de coût minimum + équité', responsable: '', ecran: null },
  { id: 'F14', nom: 'Sélection des collectes sous contraintes de budget', algorithme: 'Sac à dos 0/1 / PLNE', responsable: '', ecran: null },
  { id: 'F15', nom: 'Comparaison de plans selon leur impact environnemental', algorithme: 'Front de Pareto', responsable: '', ecran: null },
];