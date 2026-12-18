#' @title Sommaire de résultat pour PBI 700, PBI 702 et PBI 706 en écologie
#'
#' @description Construit un tableau sommaire qui calcul la moyenne et la variance des notes finales données par chaque évaluateur.
#'
#' @param fichier Une suite de caractères définissant le chemin (et le nom) d'un fichier .xlsx qui a été généré automatiquement par un Google Form.
#'
#' @details
#'
#' Le fichier doit avoir une structure particulière pour les informations qui sont données aux étudiants soit standard. Spécifiquement, les colonnes avec les noms suivant doivent être incluse dans le fichier :
#'
#' * Nom de l’étudiant.e qui présente
#' * Nom de l’évaluateur/l’évaluatrice
#' * Rigueur scientifique - Note
#' * Rigueur scientifique - commentaires
#' * Pédagogie - Note
#' * Pédagogie - commentaires
#' * Réponse aux questions - Note
#' * Réponse aux questions - commentaires
#'
#' De plus, toutes les informations doivent être sur la première feuille Excel.
#' 
#' @return Un tableau où la moyenne et la variance des notes données à étudiants est présenté.  
#' 
#' @export
PBI700_706_summary <- function(fichier){
  
  # Charger données
  dat <- readxl::read_xlsx(fichier)
  
  # Objet de base
  noteFinal <- as.numeric(dat$`Rigueur scientifique - Note`) * 0.35 +
    as.numeric(dat$`Pédagogie - Note`) * 0.35 +
    as.numeric(dat$`Réponse aux questions - Note`) * 0.3
  
  etudiantFact <- as.factor(dat$`Nom de l’étudiant.e qui présente`)
  
  # Calculer moyenne
  noteMean <- tapply(noteFinal, etudiantFact, mean)
  
  # Calculer variance
  noteVar <- tapply(noteFinal, etudiantFact, var)
  
  # objet final
  res <- cbind(noteMean, noteVar)
  
  return(res)
}
