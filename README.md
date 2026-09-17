# PBIRapport
Construction de rapport pour les cours de séminaires de recherche au département de biologie à l'Université de Sherbrooke

# Installation du package R

```{r}
## Installation de devtools (si vous ne l'avez pas déjà)
# install.packages('devtools')

## Installation des package dépendant (si vous ne l'avez pas déjà)
# install.packages('glue')
# install.packages('purrr')
# install.packages('readxl')
# install.packages('rmarkdown')

# Charger devtools et installer le package
library(devtools)
install_github('guiblanchet/PBIRapport')
```

# Construction de rapport

Pour construire les rapports, il faut avoir un fichier .xlsx contenant les notes et les commentaires faits par les évaluateurs. La structure des fichiers varie selon les séminaires (et donc les cours).

À noter que les rapports pour tous les étudiants se construisent d'un coup en se basant sur les noms des étudiants dans le fichier .xlsx.

# Note historique

Le package contient les fonctions PBI700 et PBI702 qui étaient jadis utilisé lorsque les séminaires PBI 700 était des séminaires départementaux et donc séparé des PBI 702 et PBI 706 (dans le lointain 2025). Maintenant, comme les séminaires PBI 700, PBI 702 et PBI 706 sont données par concentration et que ce sont les mêmes formulaires qui sont utilisés pour tout ces séminaires, la fonction PBI700_706 doit être utilisé pour générer les documents à envoyer aux étudiants.      