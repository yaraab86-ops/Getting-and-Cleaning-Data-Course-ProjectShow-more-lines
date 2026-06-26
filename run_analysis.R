# run_analysis.R
# Getting and Cleaning Data Course Project

library(dplyr)

# 1. Download and unzip data if needed
url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_file <- "UCI_HAR_Dataset.zip"

if (!dir.exists("UCI HAR Dataset")) {
  if (!file.exists(zip_file)) {
    download.file(url, zip_file, mode = "wb")
  }
  unzip(zip_file)
}

data_dir <- "UCI HAR Dataset"

# 2. Read feature names and activity labels
features <- read.table(file.path(data_dir, "features.txt"), stringsAsFactors = FALSE)
activity_labels <- read.table(file.path(data_dir, "activity_labels.txt"), stringsAsFactors = FALSE)

feature_names <- features[, 2]
feature_names <- make.unique(feature_names)

# 3. Read training data
x_train <- read.table(file.path(data_dir, "train", "X_train.txt"))
y_train <- read.table(file.path(data_dir, "train", "y_train.txt"))
subject_train <- read.table(file.path(data_dir, "train", "subject_train.txt"))

# 4. Read test data
x_test <- read.table(file.path(data_dir, "test", "X_test.txt"))
y_test <- read.table(file.path(data_dir, "test", "y_test.txt"))
subject_test <- read.table(file.path(data_dir, "test", "subject_test.txt"))

# 5. Apply feature names
names(x_train) <- feature_names
names(x_test) <- feature_names

names(y_train) <- "activity"
names(y_test) <- "activity"

names(subject_train) <- "subject"
names(subject_test) <- "subject"

# 6. Merge training and test sets
train_data <- cbind(subject_train, y_train, x_train)
test_data <- cbind(subject_test, y_test, x_test)

merged_data <- rbind(train_data, test_data)

# 7. Extract only mean and standard deviation measurements
mean_std_columns <- grep("mean\\(\\)|std\\(\\)", names(merged_data), value = TRUE)

selected_data <- merged_data[, c("subject", "activity", mean_std_columns)]

# 8. Use descriptive activity names
selected_data$activity <- activity_labels$V2[match(selected_data$activity, activity_labels$V1)]

# 9. Clean variable names
names(selected_data) <- gsub("\\(\\)", "", names(selected_data))
names(selected_data) <- gsub("-", "_", names(selected_data))
names(selected_data) <- gsub("^t", "time_", names(selected_data))
names(selected_data) <- gsub("^f", "frequency_", names(selected_data))
names(selected_data) <- gsub("BodyBody", "Body", names(selected_data))
names(selected_data) <- make.names(names(selected_data), unique = TRUE)

# 10. Create tidy dataset with averages for each subject and activity
tidy_data <- selected_data %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

# 11. Write final tidy data file
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)

print("tidy_data.txt created successfully")