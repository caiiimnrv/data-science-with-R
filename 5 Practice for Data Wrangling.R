# Activity 6: Practice for Data Wrangling
# This is part of the training on Introduction to Data Science using R
# Resource Speaker: Paolo G. Hilado MSc.(Data Science)
# Date: March 27-29, 2025
# Name of Participant: John Cairo Minerva

# Load the needed library
library(openxlsx)

# Open the file labeled as Experiment4.xlsx - Sheet1
df <- read.xlsx("Experiment4.xlsx", sheet = "Sheet1")

# Check the structure of the data frame
str(df)

# Include only the relevant columns
df <- df[, -1]

# Check the first 6 rows and the columns
head(df)

# Check for missing cases
missing <- df[!complete.cases(df),]

# Upon verification with the source
# It is confirmed that record index 9 should be Post with 40.1 Mass,
# record index 15 should be Pre, and record index 18 should have 35.1 Mass.
# Change the missing cases with these values accordingly.
df[9,]$Adm. <- "Post"
df[9,]$MassG <- 40.1

df[15,]$Adm. <- "Pre"

df[18,]$MassG <- 35.1

# Check if we still have missing cases
df[!complete.cases(df),]

# Save the cleaned dataset into a new .xlsx file
# labeled as CleanExperiment4.xlsx
write.xlsx(df, "CleanExperiment4.xlsx")
write.csv(df, "CleanExperiment4.csv")
