# Activity 1: Loading data from different file types
# This is part of the training on Introduction to Data Science using R
# Resource Speaker: Paolo G. Hilado MSc.(Data Science)
# Date: March 27-29, 2025
# Name of Participant: John Cairo Minerva

# Opening a .CSV file labeled "ExperimentOne.csv"
# Code to open the file and store it in a variable
df1 <- read.csv("ExperimentOne.csv")
df1

# Opening a .XLSX file labeled "Experiment1.xlsx" - Sheet1
# Load the necessary library
install.packages("openxlsx")
library(openxlsx)

# Code to open the file and store it in a variable
df2 <- read.xlsx("Experiment1.xlsx", sheet = "Sheet1")

# Opening a .SAV file labeled "Data on Crime.sav"
# Load the necessary library
install.packages("haven")
library(haven)

# Code to open the file and store it in a variable
df3 <- read_sav("Data on Crime.sav")
df3conv <- data.frame(df3)

# Handling megabytes data size on CSV
# Usual process may be inefficient
# Example:
system.time({df_csv <- read.csv("MB_Data.csv")})

# Efficient approach
# Load Library
install.packages("data.table")
library(data.table)
system.time({df_csv <- fread("MB_Data.csv")})

# Handling megabytes data size on XLSX
# Usual process may be inefficient
# Example:
system.time({df_xlsx1 <- read.xlsx("MB_Data.xlsx")})

# Efficient approach
# Load Library
library(readxl)
system.time({df_xlsx2 <- read_xlsx("MB_Data.xlsx")})

# Opening a .RDS file
system.time({df_rds <- readRDS("MB_Data.rds")})

# How to save a file as .rds
saveRDS(df_csv, "My1stRDS.rds")
df_1stRDS <- readRDS("My1stRDS.rds")
