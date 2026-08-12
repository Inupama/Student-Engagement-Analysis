# =========================================================
# TPSM Assignment - Data Cleaning & Preparation
# =========================================================

# Set working directory
setwd("C:\\Users\\ASUS\\Downloads")

# Load dataset
df <- read.csv("cleaned_dataset.csv")

# Check data
names(df)
str(df)
summary(df)

# Convert variables to correct type
df$exam_score <- as.numeric(df$exam_score)
df$active_ratio <- as.numeric(df$active_ratio)

# Rename learning group column if necessary
names(df)[5] <- "learning_group"

# Create learning groups using median split
median_value <- median(df$active_ratio, na.rm = TRUE)

df$learning_group <- ifelse(df$active_ratio >= median_value,
                            "Active",
                            "Passive")

df$learning_group <- factor(df$learning_group,
                            levels = c("Passive", "Active"))

# Check results
median_value
table(df$learning_group)

