# =========================================================
# TPSM Assignment - Regression Visualization
# =========================================================

library(ggplot2)

# Scatter Plot with Regression Line
ggplot(df,
       aes(x=active_ratio,
           y=exam_score)) +
  geom_point(alpha=0.2,
             color="grey") +
  geom_smooth(method="lm",
              color="red",
              se=FALSE) +
  labs(title="Regression: Active Engagement vs Exam Score",
       x="Active Ratio",
       y="Exam Score") +
  theme_minimal()

# Mean Exam Scores
aggregate(exam_score ~ learning_group,
          data=df,
          mean)