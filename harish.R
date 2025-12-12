setwd("C:/Users/hp/Downloads/archive (14)")

library(tidyverse)
library(ggplot2)
library(dplyr)
library(ggpubr)
library(car)

# Load dataset 
cardio <- read_csv("8- cardiovascular-disease-death-rate-who-mdb.csv")

str(cardio)

colnames(cardio) <- make.names(colnames(cardio))
head(cardio)

# Rename relevant columns 
colnames(cardio) <- c("Country", "Code", "Year", "Cardio_Death_Rate")

# Remove missing and non-numeric entries
cardio <- cardio %>%
  filter(!is.na(Cardio_Death_Rate)) %>%
  mutate(Cardio_Death_Rate = as.numeric(Cardio_Death_Rate))

# Create grouping variable based on median mortality rate
median_rate <- median(cardio$Cardio_Death_Rate, na.rm = TRUE)
cardio <- cardio %>%
  mutate(Group = ifelse(Cardio_Death_Rate >= median_rate, "High_mortality", "Low_mortality"))