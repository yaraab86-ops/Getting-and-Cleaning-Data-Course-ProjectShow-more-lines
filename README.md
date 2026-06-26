# Getting and Cleaning Data Course Project

## Overview
This repository contains the submission files for the Getting and Cleaning Data Course Project.

The project uses data from the Human Activity Recognition Using Smartphones Dataset.

## Files in this Repository

- run_analysis.R: R script used to download, read, clean, transform, and summarize the data.
- tidy_data.txt: Final tidy data set containing the average of each selected variable for each subject and activity.
- CodeBook.md: Description of the data, variables, and transformations performed.
- README.md: Explanation of the project files and how the analysis was performed.

## How the Script Works

The script run_analysis.R performs the following steps:

1. Downloads and unzips the dataset if it is not already available.
2. Reads the training and test data files.
3. Merges the training and test datasets into one dataset.
4. Extracts only measurements on the mean and standard deviation.
5. Replaces activity codes with descriptive activity names.
6. Cleans and labels variable names.
7. Creates a second independent tidy data set with the average of each variable for each subject and activity.
8. Writes the final tidy dataset to tidy_data.txt.

## Running the Analysis

To run the analysis, place run_analysis.R in the working directory and run:

source("run_analysis.R")

The script will create the output file tidy_data.txt.
