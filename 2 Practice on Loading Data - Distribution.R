# Activity 2: Practice on Loading data from different file types
# This is part of the training on Introduction to Data Science using R
# Resource Speaker: Paolo G. Hilado MSc.(Data Science)
# Date: March 27-29, 2025
# Name of Participant: John Cairo Minerva

# Opening a .CSV file
# Open the file labeled as ExperimentTwo.csv
# Code to open the file and store it in a variable
library(data.table)
df1 <- fread("ExperimentTwo.csv")
df1 <- data.frame(df1)
df1

# Opening a .XLSX file
# Open the file labeled as Experiment2.csv 
# Be sure to open Sheet1 of the said file
# Load the necessary library
library(readxl)

# Code to open the file and store it in a variable
df2 <- read_xlsx("Experiment2.xlsx", sheet = "Sheet1")
df2 <- data.frame(df2)

# Opening a .SAV file
# Open the file labeled as Data on House Price.sav
# Load the necessary library
library(haven)
df3 <- read_sav("Data on House Price.sav")

# Code to open the file and store it in a variable
df3 <- data.frame(df3)
