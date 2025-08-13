# Activity 5: Data Wrangling
# This is part of the training on Introduction to Data Science using R
# Resource Speaker: Paolo G. Hilado MSc.(Data Science)
# Date: March 27-29, 2025
# Name of Participant: John Cairo Minerva

# Load the necessary libraries
library(haven)

# Open the file labeled as Personality.sav
df <- read_spss("Personality.sav")
View(df)

# Check the structure of the data set
str(df)

# Check the first 6 rows
head(df)

# Convert it to data frame
df <- data.frame(df)

# Check the structure of the data set
str(df)

# Check the first 6 rows
head(df)

# Check the cells for missing cases
which(is.na(df))

# Retrieve a sample row with missing cases
df[40,]

# Correcting a specific value from an individual record
# Example: Enter the value 5 in row 40 of column Pers01
# View the particular row
View(df[40,])

# Placing in the value 5 for the said row and column
df[40,1] <- 5

# Double Check
View(df[40,])

# Retrieve all rows with complete cases and
# save it in a variable labeled as complete
complete <- df[complete.cases(df),]

# Retrieve all rows with missing cases and
# save it in a variable labeled as missing
missing <- df[!complete.cases(df),]

# For demonstration purposes only
# Be extra careful of doing this in real 
# projects to avoid biases
# Doing mean imputation
mean_imputed <- data.frame(apply(missing, 2, function(x) {
  ifelse(is.na(x), mean(x, na.rm = TRUE), x)
}))

# Double check to see that there are no more missing cases
check1 <- mean_imputed[!complete.cases(mean_imputed),]

# Doing median imputation
median_imputed <- data.frame(apply(missing, 2, function(x) {
  ifelse(is.na(x), median(x, na.rm = TRUE), x)
}))

# Double check to see that there are no more missing cases
check2 <- median_imputed[!complete.cases(median_imputed),]

# Doing mode imputation
# Sharing this custom function to get the mode
find_mode <- function(x) {
  unique_vals <- unique(na.omit(x)) # Remove NAs and find unique values
  freqs <- tabulate(match(x, unique_vals)) # Count occurrences
  mode_val <- unique_vals[which.max(freqs)] # Find the most frequent value
  return(mode_val)
}

# Doing mode imputation
mode_imputed <- data.frame(apply(missing, 2, function(x) {
  ifelse(is.na(x), find_mode(x), x)
}))

# Double check to see that there are no more missing cases
check3 <- mode_imputed[!complete.cases(mode_imputed),]

# Saving our clean data set as a csv file
write.csv(mean_imputed, "Mean_Imputed_df.csv")

# Saving our clean data set as a xlsx file
write.xlsx(median_imputed, "Median_Imputed_df.xlsx")

# Saving our clean data set as a RDS file
saveRDS(mode_imputed, "Mode_Imputed_df.rds")
