# Activity 3: Working with Data Frames
# This is part of the training on Introduction to Data Science using R
# Resource Speaker: Paolo G. Hilado MSc.(Data Science)
# Date: March 27-29, 2025
# Name of Participant: John Cairo Minerva

# Installing packages openxlsx
# install.packages("openxlsx")

#Loading required package openxlsx
library(openxlsx)

# Opening a .xlsx file labeled "Experiment1.xlsx"
df <- read.xlsx("Experiment1.xlsx", sheet = "Sheet1")
df

#Check the first 6 rows of the dataset
head(df)

#Check the first "X" rows of the dataset
head(df, 7)

#Check the last 6 rows of the dataset
tail(df)

#Check the last "X" rows of the dataset
tail(df, 12)

#Check the structure of variables in the dataset
str(df)

#Get a summary of the dataset
summary(df)

# Slicing the Data Frame
# Retrieving values from the column labelled Pre
df$Pre

# Slicing the Data Frame
# Retrieving values from the column labelled Post
df$Post

# Slicing the Data Frame
# Retrieving values from the column labelled Group
df$Group

# Slicing the Data Frame
# Retrieving values from Row 1
df[1,]

# Slicing the Data Frame
# Retrieving values from Row 10-25
df[10:25,]

# Slicing the Data Frame
# Retrieving values from Row 2,7,10,11
df[c(2,7,10,11),] #concatenate

# Slicing the Data Frame
# Retrieving values from Row 10 to 15 and 27 to 35
df[c(10:15,27:35),] 

# Conditional subset (Retrieving observations from Cntrl)
df[df$Group == "Cntrl",]

# Conditional subset (Retrieving observations from Tx)
df[df$Group == "Tx",]

#Retrieve Pretest scores from Control
df[df$Group == "Cntrl",]$Pre
df[df$Group == "Cntrl", 1]

#Retrieve Pretest scores from Tx
df[df$Group == "Tx",]$Pre
df[df$Group == "Txl", 1]

#Retrieve PostTest scores from Control
df[df$Group == "Cntrl",]$Post
df[df$Group == "Cntrl", 2]

#Retrive PostTest scores from Tx
df[df$Group == "Tx",]$Post
df[df$Group == "Tx", 2]

