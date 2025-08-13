# Regression Hyperparameter Tuning

# L1 Regression ------------------------------------------------------------
# Install and load the necessary packages
install.packages("glmnet")
install.packages("caret")
library(glmnet)
library(caret)

# Load the mtcars dataset
data(mtcars)
view(mtcars)

# Split the data into training and testing sets
set.seed(123)  # For reproducibility
trainIndex <- createDataPartition(mtcars$mpg, p = 0.8, list = FALSE)
trainData <- mtcars[trainIndex, ]
testData <- mtcars[-trainIndex, ]


# Set up the training control
train_control <- trainControl(method = "cv", number = 5)

# Define the grid of hyperparameters
tune_grid <- expand.grid(alpha = 1,  # Lasso regression (alpha = 1)
                         lambda = seq(0.001, 0.1, by = 0.001))

# Train the model with hyperparameter tuning
set.seed(123)  # For reproducibility
model <- train(mpg ~ ., data = trainData, method = "glmnet",
               trControl = train_control, tuneGrid = tune_grid,
               preProcess = c("center", "scale"))

# Make predictions on the test set
predictions <- predict(model, newdata = testData)

# Calculate performance metrics
metrics <- postResample(pred = predictions, obs = testData$mpg)
metrics

saveRDS(model, "LassoModel.rds")

# L2 Regression ------------------------------------------------------------
# Load necessary libraries
library(MASS)
library(glmnet)
library(caret)

# Load the Boston Housing dataset
data("Boston")

# Perform Data Partitioning
set.seed(123)
trainIndex <- createDataPartition(Boston$medv, p =0.8, list = FALSE, times = 1)
train <- Boston[trainIndex,]
test <- Boston[-trainIndex,]


# Set up cross-validation
set.seed(123)
train_control <- trainControl(method = "cv", number = 5)

# Define the grid of hyperparameters
tune_grid <- expand.grid(alpha = 0,  # Ridge regression (alpha = 0)
                         lambda = seq(0.001, 0.1, by = 0.001))

# Train the model using cross-validation
model <- train(medv ~ ., data = train, method = "glmnet",
               trControl = train_control, tuneGrid = tune_grid,
               preProcess = c("center", "scale"))

# Print the best model and its hyperparameters
print(model$bestTune)
print(model)

# Predict on the training set
predictions <- predict(model, newdata = test)

# Calculate performance metrics
metrics <- postResample(pred = predictions, obs = test$medv)
metrics

# L1 Regression Boston------------------------------------------------------------
# Install and load the necessary packages
library(MASS)
library(glmnet)
library(caret)

# Load the data set
data("Boston")

# Split the data into training and testing sets
set.seed(123) # For reproducibility
trainIndex <- createDataPartition(Boston$medv, p = 0.8, list = FALSE)
trainData <- Boston[trainIndex, ]
testData <- Boston[-trainIndex, ]

# Set up the training control
train_control <- trainControl(method = "cv", number = 5)

# Define the grid of hyperparameters
tune_grid <- expand.grid(alpha = 1, # Lasso regression (alpha = 1)
                         lambda = seq(0.001, 0.1, by = 0.001))

# Train the model with hyperparameter tuning + feature scaling
set.seed(123) # For reproducibility
model <- train(medv ~ ., data = trainData, method = "glmnet",
               trControl = train_control, tuneGrid = tune_grid,
               preProcess = c("center", "scale"))

# Make predictions on the test set
predictions <- predict(model, newdata = testData)

# Calculate performance metrics
metrics <- postResample(pred = predictions, obs = testData$medv)

# L2 Regression mtcars------------------------------------------------------------
# Install and load the necessary packages
library(MASS)
library(glmnet)
library(caret)

# Load the mtcars dataset
data(mtcars)
View(mtcars)

# Split the data into training and testing sets
set.seed(123)  # For reproducibility
trainIndex <- createDataPartition(mtcars$mpg, p =0.8, list = FALSE, times = 1)
trainData <- mtcars[trainIndex, ]
testData <- mtcars[-trainIndex, ]

# Set up the training control
train_control <- trainControl(method = "cv", number = 5)

# Define the grid of hyperparameters
tune_grid <- expand.grid(alpha = 0,  # Ridge regression (alpha = 0)
                         lambda = seq(0.001, 0.1, by = 0.001))

# Train the model with hyperparameter tuning
set.seed(123)  # For reproducibility
model <- train(mpg ~ ., data = trainData, method = "glmnet",
               trControl = train_control, tuneGrid = tune_grid,
               preProcess = c("center", "scale"))

# Make predictions on the test set
predictions <- predict(model, newdata = testData)
predictions

# Calculate performance metrics
metrics <- postResample(pred = predictions, obs = testData$mpg)
metrics

# Save the model
saveRDS(model, "mtcars_mpg_model.rds")
