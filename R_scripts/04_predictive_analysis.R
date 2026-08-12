# =========================================================
# TPSM Assignment - Predictive Analysis
# =========================================================

library(ggplot2)

# Linear Regression
model <- lm(exam_score ~ active_ratio, data=df)

summary(model)

# Regression with Learning Group
model_group <- lm(exam_score ~ active_ratio + learning_group,
                  data=df)

summary(model_group)

# Prediction Data
new_data <- expand.grid(
  active_ratio=seq(0,1,length.out=100),
  learning_group=levels(df$learning_group)
)

new_data$predicted_score <- predict(model_group,
                                    newdata=new_data)

# Prediction Plot
ggplot(new_data,
       aes(x=active_ratio,
           y=predicted_score,
           color=learning_group)) +
  geom_line(size=1.2) +
  scale_color_manual(values=c("Passive"="orange",
                              "Active"="blue")) +
  labs(title="Predicted Exam Score by Engagement and Learning Group",
       x="Active Ratio",
       y="Predicted Exam Score",
       color="Group") +
  theme_minimal()

