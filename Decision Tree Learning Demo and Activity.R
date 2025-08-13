# Decision Trees with Iris ----------------------------------------------------
# Load necessary libraries
library(caret)
library(rpart)
library(datasets)
library(pROC)
library(MLmetrics)
library(rpart.plot)

# Load the iris dataset
data(iris)

# Split the dataset into training and test sets
set.seed(123)
train_index <- createDataPartition(iris$Species, p = 0.7, list = FALSE)
train_data <- iris[train_index, ]
test_data <- iris[-train_index, ]

# Define the control using a cross-validation method
train_control <- trainControl(method = "cv", number = 5)

# Define the grid of hyperparameters to tune
tune_grid <- expand.grid(cp = seq(0.01, 0.1, by = 0.01))

# Train the model using the training data
set.seed(123)
dt_model <- train(
  Species ~ ., 
  data = train_data, 
  method = "rpart", 
  trControl = train_control, 
  tuneGrid = tune_grid,
  preProcess = c("center", "scale")
)

# Print the best model
print(dt_model$bestTune)

# create a decision tree visualization
rpart.plot(dt_model$finalModel)

# Make predictions on the test set
predictions <- predict(dt_model, newdata = test_data)

# Evaluate the model performance
conf_matrix <- confusionMatrix(predictions, test_data$Species)
print(conf_matrix)

# Decision Trees with CO2 ----------------------------------------------------
# Load the CO2 data set
library(caret)
library(rpart)
library(datasets)
library(pROC)
library(MLmetrics)
library(rpart.plot)
library(openxlsx)

df <- read.xlsx("CO2New.xlsx", sheet = "Sheet 1")

# View the first few rows of the dataset
head(df)

# Example of using decision trees with CO2
df <- df[, -1]
head(df)

# Convert the 'Type' and 'Treament' column to a factor for classification
df$Type <- as.factor(df$Type)
df$Treatment <- as.factor(df$Treatment)

# Split the dataset into training and test sets
set.seed(123)
train_index <- createDataPartition(df$Type, p = 0.7, list = FALSE)
train_data <- df[train_index, ]
test_data <- df[-train_index, ]

# Define the control using a cross-validation method
train_control <- trainControl(method = "cv", number = 5)

# Define the grid of hyperparameters to tune
tune_grid <- expand.grid(cp = seq(0.01, 0.1, by = 0.01))

# Train the decision tree model
set.seed(123)
dt_model <- train(
  Type ~ ., 
  data = train_data, 
  method = "rpart", 
  trControl = train_control, 
  tuneGrid = tune_grid,
  preProcess = c("center", "scale")
)

# Print the best model
print(dt_model$bestTune)
rp <- rpart.plot(dt_model$finalModel)

# Make predictions on the test set
predictions <- predict(dt_model, newdata = test_data)

# Create a confusion matrix
conf_matrix <- confusionMatrix(predictions, test_data$Type)
print(conf_matrix)

# Evaluate the model performance


# Compute F1-score for each class


# Compute AUC for each class
# Convert factors to numeric for AUC calculation

# Compute AUC using one-vs-all approach
