# Load required libraries
library(dplyr)
library(readr)

# Load the dataset (Update the file path to match your directory)
student_data <- read.csv("student_data.csv")

# ---------------------------------------------------------
# 1. Show details of students whose final_exam_mark > 80
# ---------------------------------------------------------
high_scorers <- student_data %>% filter(final_exam_mark > 80)
View(high_scorers)

# ---------------------------------------------------------
# 2. Arrange dataset in ascending order by coursework_mark
# ---------------------------------------------------------
# Note: Using 'coursework_mark' as per the dataset structure in the lecture
arranged_data <- student_data %>% arrange(coursework_mark)
View(arranged_data)

# ---------------------------------------------------------
# 3. Display only student_name and final_exam_mark
# ---------------------------------------------------------
selected_data <- student_data %>% select(student_name, final_exam_mark)
View(selected_data)

# ---------------------------------------------------------
# 4. Specify the number of rows and columns
# ---------------------------------------------------------
cat("Number of rows:", nrow(student_data), "\n")
cat("Number of columns:", ncol(student_data), "\n")

# ---------------------------------------------------------
# 5. Obtain and show dataset details
# ---------------------------------------------------------
# str() displays the internal structure and data types
str(student_data)

# summary() provides descriptive statistics (min, max, median, mean, quartiles)
summary(student_data)

# head() displays the first few rows for a quick overview
head(student_data)

# ---------------------------------------------------------
# 6. Identify and detect outliers (using final_exam_mark)
# ---------------------------------------------------------
# A. Visual Detection using Boxplot
boxplot(student_data$final_exam_mark, 
        main = "Boxplot to Detect Outliers", 
        ylab = "Final Exam Mark",
        col = "lightblue")

# B. Mathematical Detection using the IQR Method
first_q <- quantile(student_data$final_exam_mark, 0.25)
third_q <- quantile(student_data$final_exam_mark, 0.75)
iqr_val <- IQR(student_data$final_exam_mark)

# Calculate lower and upper extremes
le <- first_q - 1.5 * iqr_val
ue <- third_q + 1.5 * iqr_val

# Extract and print the outliers
outliers <- student_data$final_exam_mark[student_data$final_exam_mark < le | 
                                         student_data$final_exam_mark > ue]
cat("\nDetected Outliers:\n")
print(outliers)
