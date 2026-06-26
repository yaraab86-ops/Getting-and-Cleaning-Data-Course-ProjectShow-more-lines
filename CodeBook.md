# CodeBook

## Project Description
This code book describes the data, variables, and transformations performed for the Getting and Cleaning Data Course Project.

The source data comes from the Human Activity Recognition Using Smartphones Dataset.

## Source Data
The original dataset contains data collected from the accelerometers and gyroscopes of Samsung Galaxy S smartphones.

The dataset includes measurements from 30 subjects performing six activities:

- WALKING
- WALKING_UPSTAIRS
- WALKING_DOWNSTAIRS
- SITTING
- STANDING
- LAYING

## Files Used
The following files were used from the UCI HAR Dataset:

- features.txt: contains the variable names
- activity_labels.txt: contains descriptive activity names
- train/X_train.txt: training measurements
- train/y_train.txt: training activity codes
- train/subject_train.txt: training subject identifiers
- test/X_test.txt: test measurements
- test/y_test.txt: test activity codes
- test/subject_test.txt: test subject identifiers

## Transformations Performed
The script run_analysis.R performs the following steps:

1. Downloads and unzips the dataset if needed.
2. Reads training and test datasets.
3. Assigns variable names from features.txt.
4. Merges the training and test datasets into one dataset.
5. Extracts only measurements containing mean() or std().
6. Replaces activity codes with descriptive activity names.
7. Cleans variable names by removing parentheses, replacing hyphens with underscores, and expanding prefixes.
8. Creates a second independent tidy dataset containing the average of each variable for each subject and each activity.
9. Writes the final tidy dataset to tidy_data.txt.

## Variables in tidy_data.txt

- subject: Identifier of the participant, ranging from 1 to 30.
- activity: Descriptive activity name.
- All remaining variables: Average values of the selected mean and standard deviation measurements for each subject and activity.

## Notes on Variable Names

The variable names were cleaned as follows:

- Parentheses were removed.
- Hyphens were replaced with underscores.
- Prefix t was replaced with time_.
- Prefix f was replaced with frequency_.
- Duplicate names were made unique using make.names().

## Output

The final output file is:

- tidy_data.txt

This file contains the average of each selected measurement for each activity and each subject.
