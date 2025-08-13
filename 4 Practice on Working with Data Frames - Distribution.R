# Activity 4: Practice on Working with Data Frames
# This is part of the training on Introduction to Data Science using R
# Resource Speaker: Paolo G. Hilado MSc.(Data Science)
# Date: March 27-29, 2025
# Name of Participant: John Cairo Minerva


#Loading required package
library(readxl)

# Open the Experiment3.xlsx file
df <- read_xlsx("Experiment3.xlsx", sheet = "Sheet1")
df <- data.frame(df)

#Check the first 10 rows of the dataset
head(df, 10)

#Check the last 10 rows of the dataset
tail(df, 10)

#Check the structure of variables in the dataset
str(df)

#Get a summary of the dataset
summary(df)

# Drop the first column of the data frame
df[, 2:5]
df <- df[, -1]

# Slicing the Data Frame
# Retrieving values from the column Weight
df$Weight

# Slicing the Data Frame
# Retrieving values from the column Stalk
df$Stalk

# Slicing the Data Frame
# Retrieving the records with Weight > 50
df[df$Weight > 50, ]

# Slicing the Data Frame
# Retrieving the records with Length <= 350
df[df$Length <= 350, ]

# Slicing the Data Frame
# Retrieving values from Rows 1,5,15
df[c(1, 5, 15), ]

# Slicing the Data Frame
# Retrieving values from Rows 7:12 to only include
# the columns Weight and Stalk
df[7:12, c(2, 4)]

# Conditional subset (Retrieving observations from Treatment)
df[df$Group == "Treatment", ]

# Conditional subset (Retrieving observations from Control)
df[df$Group == "Control", ]

#Retrieve Group, Weight, and Stalk measures from Treatment Group
df[df$Group == "Treatment", -3]
df[df$Group == "Treatment", c(1,2,4)]
df[df$Group == "Treatment", c("Group", "Weight", "Stalk")]

#Retrieve Group, Weight, and Stalk measures from Control Group
df[df$Group == "Control", -3]
df[df$Group == "Control", c(1,2,4)]
df[df$Group == "Control", c("Group", "Weight", "Stalk")]


