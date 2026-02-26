# Getting and Cleaning Data Course Project

This repository contains the R code and documentation for the Samsung Galaxy S smartphone wearable computing data analysis.

### Repository Files
* **run_analysis.R**: The script that performs the data preparation and cleaning.
* **FinalTidyData.txt**: The final output file containing the averages for each subject and activity.
* **CodeBook.md**: A document describing the variables, the data, and the transformations performed.
* **README.md**: This file, providing an overview of the project.

### Data Processing Steps
The 'run_analysis.R' script follows these five steps:
1. Merges the training and test sets to create one data set.
2. Extracts only the measurements on the mean and standard deviation for each measurement.
3. Uses descriptive activity names to name the activities in the data set.
4. Appropriately labels the data set with descriptive variable names.
5. Creates a second, independent tidy data set with the average of each variable for each activity and each subject.
