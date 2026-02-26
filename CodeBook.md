# Code Book - Human Activity Recognition Project

## Project Description
This project takes raw data from the Samsung Galaxy S smartphone accelerometer and gyroscope and transforms it into a tidy dataset containing the averages of mean and standard deviation measurements.

## The Tidy Dataset
The resulting file 'FinalTidyData.txt' contains 180 observations of 68 variables.

### Measurements
All measurements are numerical and represent the average of the mean/standard deviation for that specific activity and subject.


## Transformations
1. Merged training and test sets using 'rbind'.
2. Combined subjects, activities, and features using 'cbind'.
3. Extracted columns containing mean() or std() using grep.
4. Replaced activity IDs with descriptive strings from 'activity_labels.txt'.
5. Cleaned variable names using 'gsub'.
6. Grouped the data by subject and activity and calculated the mean for all variables.