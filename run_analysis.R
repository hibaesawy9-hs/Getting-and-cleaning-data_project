# Read all data frames
train_x <- read.table("train/X_train.txt")
train_y <- read.table("train/y_train.txt")
train_subject <- read.table("train/subject_train.txt")

test_x <- read.table("test/X_test.txt")
test_y <- read.table("test/y_test.txt")
test_subject <- read.table("test/subject_test.txt")

# Merge the rows (Train + Test)
X_data <- rbind(train_x, test_x)
Y_data <- rbind(train_y, test_y)
Subject_data <- rbind(train_subject, test_subject)

# Merge the columns to get one big data frame
All_Data <- cbind(Subject_data, Y_data, X_data)
features <- read.table("features.txt")

# Identify columns with mean() or std()
selected_columns <- grep("-(mean|std)\\(\\)", features[, 2])

# Subset the measurements and add Subject and Activity (columns 1 and 2)
Tidy_Sub <- All_Data[, c(1, 2, selected_columns + 2)]
activities <- read.table("activity_labels.txt")

# Replace numeric IDs with text labels
Tidy_Sub[, 2] <- activities[Tidy_Sub[, 2], 2]
# Get the current names
current_names <- names(Tidy_Sub)

# Use gsub to clean them up
names(Tidy_Sub) <- gsub("^t", "Time", names(Tidy_Sub))
names(Tidy_Sub) <- gsub("^f", "Frequency", names(Tidy_Sub))
names(Tidy_Sub) <- gsub("Acc", "Accelerometer", names(Tidy_Sub))
names(Tidy_Sub) <- gsub("Gyro", "Gyroscope", names(Tidy_Sub))
names(Tidy_Sub) <- gsub("Mag", "Magnitude", names(Tidy_Sub))
names(Tidy_Sub) <- gsub("BodyBody", "Body", names(Tidy_Sub))
library(dplyr)

# Group by Subject and Activity, the mean for every other column
Final_Tidy_Data <- Tidy_Sub %>%
  group_by(V1, V1.1) %>% 
  summarise_all(list(mean))

# Save the file 
write.table(Final_Tidy_Data, "FinalTidyData.txt", row.name=FALSE)