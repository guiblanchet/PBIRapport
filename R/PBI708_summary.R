#' @title Sommaire de résultat pour PBI 708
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
PBI708_summary <- function(fichier){
  
  # Charger données
  dat <- readxl::read_xlsx(fichier)
  
  # Objet de base
  noteFinal <- as.numeric(dat$`Rigueur scientifique - Note`) * 0.2 +
               as.numeric(dat$`Pédagogie - Note`) * 0.60 +
               as.numeric(dat$`Réponse aux questions - Note`) * 0.2

  etudiantFact <- as.factor(dat$`Nom de l’étudiant.e qui présente`)
  
  # Calculer moyenne
  noteMean <- tapply(noteFinal, etudiantFact, mean, na.rm = TRUE)
  
  # Calculer variance
  noteVar <- tapply(noteFinal, etudiantFact, var, na.rm = TRUE)
  
  # objet final
  res <- cbind(noteMean, noteVar)
  
  return(res)
}
