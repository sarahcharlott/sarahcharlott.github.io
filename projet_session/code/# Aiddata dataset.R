# Aiddata dataset
# Projet de Session
# Visualisation des données

 # 1. Opening and updating the packages I want to use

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

# 2. Defining my data

dd <- read_excel("donnees/Aiddata/AidData.xlsx", sheet = "GCDF_3.0")

# 3. First Overview of data
glimpse(dd)
ncol(dd)      #Columns: 126
nrow(dd)      #Rows: 20,985

# Middle Eastern Context
dd%>%filter(`Recipient Region`=="Middle East")
# A tibble: 651 × 126

# Analysis of Yemen

dd %>%filter(Recipient=='Yemen') # 89 rows × 126 columns
# Yemen received 89 of the 20985 investments
# Yemen's share within the Middle East is 89 out of 651

Yemen <- dd %>%filter(Recipient=='Yemen')

glimpse(Yemen)

#Commitment_Year <- Yemen %>%arrange(`Commitment Year`) %>% pull(`Commitment Year`)
#Implementation_Start_Year <- Yemen %>%arrange(`Implementation Start Year`)  %>% pull(`Implementation Start Year`)
#which(Commitment_Year != Implementation_Start_Year)

# 4. Plotting the Intents of Chinese Investment in Yemen
ggplot(Yemen, aes(y = `Intent`)) + geom_bar(fill="lightblue")

# Ordering the Sectors alphabestically
Yemen$Intent <- factor(Yemen$`Intent`, 
                       levels= sort(unique(Yemen$`Intent`), decreasing=TRUE))
ggplot(Yemen, aes(y = `Intent`)) + geom_bar(fill="lightblue")

# Consulted the internet for correct terminology of sorting alphabetically at this point.
# Good overview but not that helpful, maybe sectors are more interesting for an in depht analysis.

# 5. Plotting the Sectors of Chinese Investment in Yemen

ggplot(Yemen, aes(y = `Sector Name`)) + geom_bar()

# Ordering the Sectors alphabestically

Yemen$`Sector Name` <- factor(Yemen$`Sector Name`,
                              levels = sort(unique(Yemen$`Sector Name`), decreasing = TRUE))
ggplot(Yemen, aes(y = `Sector Name`)) + geom_bar()

# Filling the Graph with colour
ggplot(Yemen, aes(y = `Sector Name`, fill=`Sector Name`)) + geom_bar() +
  theme(legend.position = "none")
# Claude recommended to add the `+ theme(legend.position = "none")`, without the Graph was not well readable, as the names of sectors were displayed twice.

# Verifying share of relevant sectors
glimpse(Yemen)
Yemen$`Sector Name`
Yemen%>%filter(`Sector Name`=="UNALLOCATED/UNSPECIFIED")
# 18 x UNALLOCATED/UNSPECIFIED

Yemen%>%filter(`Sector Name`=="OTHER MULTISECTOR")
# = 1

# 19+1 results out of 89 can not be interpreted

Yemen%>%filter(`Sector Name`=="GOVERNMENT AND CIVIL SOCIETY")
# = 10

Yemen%>%filter(`Sector Name`=="EDUCATION")
# = 9
