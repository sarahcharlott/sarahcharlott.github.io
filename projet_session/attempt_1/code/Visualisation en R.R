
# Projet de Session
# Visualisation des données

 #install.packages("tidyverse")
 #install.packages("scales")
 #install.packages("patchwork")
 #install.packages("modelsummary")
 #install.packages("wordcloud")
 #install.packages("tm")
 #install.packages("pdftools") 
 #install.packages("janitor") 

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
library(janitor)

# update.packages(ask = FALSE, checkBuilt = TRUE) 

# defining my data

dossier_donnees <- "C:/Users/charl/sarahcharlott.github.io/projet_session/data"

da <- read_excel(file.path(dossier_donnees, "Dataset.xls"))
db <- pdf_text(file.path(dossier_donnees, "dataset.pdf"))

dir.create("graphs", showWarnings = FALSE) #sauvegarder graphiques

glimpse(da)

# I want to see in which years most articles were written.
# entryDate
# Line Graph

# x = da$entryDate
# y= number of articles per entry date

# I need to prepare my data for this graph. R can't use the entries as they are in the format "Jan 20, 2015" as categorical variables.
# Claude mentions: The text has to become a real date, otherwise ggplot sorts it alphabetically.

articles_per_date <- da %>%
  mutate(date = as.Date(`entryDate`, format = "%b %d, %Y")) %>%
  count(date)

# First graph

ggplot(articles_per_date, aes(x= date, y=n))+geom_line()+expand_limits(y=0) 

# I want to see if i can crop to the data.

ggplot(articles_per_date, aes(x= date, y=n))+geom_line()+expand_limits(y=0) + ylim(0, 50)

ggplot(articles_per_date, aes(x= date, y=n))+geom_line()+expand_limits(y=0) + ylim(0, 20)
 
# I want to filter for the years in which most authors wrote about the topic.

ggplot(da, aes(x = year)) + geom_bar()

# I want to filter for places now

glimpse(da)
ggplot(da, aes(x = placeOfPublication)) + geom_bar()

# Now i want to approach my hypothesis: "China is interested solely in economic enrichment not in actual peace making."
# I realize that my initial factiva search "China AND Yemen AND Investment" might be biased. I will deal eith this in two ways:
# 1. Word search the
# 2. I could run another ProQuest search "China AND Yemen AND Peace" and compare number of results to my intial search.

da %>%
  mutate(n_mierals = str_count(str_to_lower(subjectTerms), "minerals")) %>%
  filter(n_minerals >= 2) %>%
  select(Title, year, n_minerals)

da %>%
  mutate(n_exports = str_count(str_to_lower(subjectTerms), "exports")) %>%
  filter(n_exports >= 2) %>%
  select(Title, year, n_exports)

ggplot(da, aes(x = subjectTerms)) + geom_bar()
