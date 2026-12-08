
# Projet de Session
# Visualisation des données

update.packages(ask = FALSE, checkBuilt = TRUE)
 #install.packages("tidyverse")
 #install.packages("scales")
 #install.packages("patchwork")
 #install.packages("modelsummary")
 #install.packages("wordcloud")
 #install.packages("tm")
 #install.packages("pdftools")   

 # opening the packages I want to use

library(tidyverse)
library(dplyr)
library(scales)        # Pour formater les axes (pourcentages, dollars)
library(patchwork)     # Pour combiner plusieurs graphiques
library(modelsummary)  # Pour les tableaux de régression
library(wordcloud)     # Pour les nuages de mots
library(tm) 
library(readxl)
library(pdftools)

# defining my data

dossier_donnees <- "C:/Users/charl/sarahcharlott.github.io/projet_session/data"

da <- read_excel(file.path(dossier_donnees, "Factiva.xls"))
db <- pdf_text(file.path(dossier_donnees, "factiva.pdf"))

dir.create("graphs", showWarnings = FALSE) #sauvegarder graphiques

glimpse(da)
glimpse(db) # :( )
