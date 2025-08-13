# Logistic Regression with AirQuality ------------------------------------------------
# Load necessary libraries
library(caret)
library(tidyverse)
library(pROC)
library(MLmetrics)

# Load the iris dataset
data(airquality)
airquality_clean <- na.omit(airquality)  # Remove rows with missing values
airquality_clean$ozone_high <- ifelse(airquality_clean$Ozone >= 50, "high", "low")
airquality_clean$ozone_high <- as.factor(airquality_clean$ozone_high)
airquality_clean$Month<- factor(airquality_clean$Month,
                                levels = c(5,6,7,8,9),
                                labels = c("May", "June", "July",
                                           "August", "September"))

# Select relevant features
data <- airquality_clean[, -6] # Remove the Day column
data <- data[, -1]  # Remove the Ozone column
head(data)

# Split the data into training and testing sets (70% training, 30% testing)
set.seed(123)
trainIndex <- createDataPartition(data$ozone_high, p = 0.7, list = FALSE, times = 1)
trainData <- data[trainIndex, ]
testData <- data[-trainIndex, ]

# Setting up Cross-Validation
train_control <- trainControl(method = "cv", 
                              number = 5, 
                              classProbs = TRUE,       # Necessary to calculate AUC
                              summaryFunction = twoClassSummary,  # Ensures metrics like AUC are available
                              savePredictions = TRUE)


# Hyperparameter tuning
tune_grid <- expand.grid(alpha = seq(0, 1, by = 0.1),  
                         lambda = seq(0.001, 0.1, length.out = 10)) 

# Training the model
set.seed(123)
logit_model <- train(ozone_high ~ ., 
                     data = trainData, 
                     method = "glmnet", 
                     family = "binomial", 
                     trControl = train_control,
                     tuneGrid = tune_grid,
                     metric = "ROC",
                     preProcess = c("center", "scale"))

# Display results
print(logit_model)

# Perform classification on the test set
predictions <- predict(logit_model, newdata = testData)
predictions

# Confusion Matrix
conf_matrix <- confusionMatrix(predictions, testData$ozone_high)
conf_matrix$table

# Compute F1-score for each class
f1_scores <- F1_Score(y_pred = predictions, y_true = testData$ozone_high, positive = NULL)
print(f1_scores)

# Compute AUC for each class
# Convert factors to numeric for AUC calculation
testData$ozone_high <- as.numeric(testData$ozone_high)
predictions <- as.numeric(predictions)

# Compute AUC using one-vs-all approach
auc_values <- multiclass.roc(testData$ozone_high, predictions)
print(auc_values)

# Logistic Regression with CO2 ------------------------------------------------

# Load necessary libraries
library(caret)
library(tidyverse)
library(pROC)
library(MLmetrics)
library(openxlsx)

# Load the CO2New dataset
df <- read.xlsx("CO2New.xlsx", sheet = "Sheet 1")
head(df)

# Select features relevant for model training
# We will use the conc and uptake in order
# to predict whether the plant is of type Quebec or Mississippi
df <- df[, c(-1, -3)]
head(df)
# data <- df[, c("conc", "uptake")]

# Split the data into training and testing sets (70% training, 30% testing)
set.seed(123) # For reproducibility
trainIndex <- createDataPartition(df$Type, p = 0.7, list = FALSE, times = 1)
trainData <- df[trainIndex, ]
testData <- df[-trainIndex, ]
View(trainData)

# Setting up Cross-Validation
train_control <- trainControl(method = "cv", 
                              number = 5, 
                               # classProbs = TRUE,       # Necessary to calculate AUC
                              # summaryFunction = twoClassSummary,  # Ensures metrics like AUC are available
                              savePredictions = TRUE)

# Hyperparameter tuning
tune_grid <- expand.grid(alpha = seq(0, 1, by = 0.1), # Elastic net 
                         lambda = seq(0.001, 0.1, length.out = 10))

# Training the model
set.seed(123)
logit_model <- train(Type ~ ., 
                     data = trainData, 
                     method = "glmnet", 
                     family = "binomial", 
                     trControl = train_control,
                     tuneGrid = tune_grid,
                     metric = "Accuracy",
                     preProcess = c("center", "scale"))

# Display the results of tuning
logit_model$bestTune
print(logit_model)

# Perform classification on the test set
predictions <- predict(logit_model, newdata = testData)
predictions

# Confusion Matrix
testData$Type <- factor(testData$Type)  # Ensure it's a factor

conf_matrix <- confusionMatrix(predictions, testData$Type)
conf_matrix$table

# Compute F1-score for each class
f1_scores <- F1_Score(y_pred = predictions, y_true = testData$Type, positive = NULL)
print(f1_scores)

# Compute AUC for each class
# Convert factors to numeric for AUC calculation
testData$Type <- as.numeric(testData$Type)
predictions <- as.numeric(predictions)

# Compute AUC using one-vs-all approach
auc_values <- multiclass.roc(testData$Type, predictions)
print(auc_values)
