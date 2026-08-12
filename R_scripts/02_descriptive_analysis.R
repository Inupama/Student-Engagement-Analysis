# =========================================================
# TPSM Assignment - Descriptive Analysis
# =========================================================

library(ggplot2)

# Summary Statistics
summary(df$exam_score)
summary(df$active_ratio)

# Mean Exam Score
aggregate(exam_score ~ learning_group, data = df, mean)

# Standard Deviation
aggregate(exam_score ~ learning_group, data = df, sd)

# Histogram - Exam Score
hist(df$exam_score,
     col="lightblue",
     border="gray40",
     main="Distribution of Exam Scores",
     xlab="Exam Score",
     ylab="Frequency")

# Boxplot - Exam Score
boxplot(df$exam_score,
        col="lightblue",
        main="Boxplot for Exam Scores",
        ylab="Exam Score")

# Histogram - Active Ratio
hist(df$active_ratio,
     col="lightblue",
     border="gray40",
     main="Distribution of Active Ratio",
     xlab="Active Ratio",
     ylab="Frequency")

# Density Plot
plot(density(df$active_ratio, na.rm=TRUE),
     col="blue",
     lwd=2,
     main="Density Plot for Active Ratio",
     xlab="Active Ratio",
     ylab="Density")

# Scatter Plot
plot(as.numeric(df$learning_group),
     df$exam_score,
     main="Exam Score by Learner Type",
     xlab="Learner Type",
     ylab="Exam Score",
     col=rgb(0.2,0.45,0.6,0.35),
     pch=16,
     cex=1.5,
     xaxt="n")

axis(1, at=c(1,2), labels=c("Passive","Active"))
grid()

# Mean Bar Chart
ggplot(df, aes(x=learning_group, y=exam_score)) +
  stat_summary(fun=mean,
               geom="bar",
               fill="lightblue",
               width=0.7) +
  labs(title="Mean Exam Score by Learner Type",
       x="Learner Type",
       y="Mean Exam Score") +
  theme_minimal()

