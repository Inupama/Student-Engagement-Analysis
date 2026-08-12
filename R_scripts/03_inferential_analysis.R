# =========================================================
# TPSM Assignment - Inferential Analysis
# =========================================================

library(ggplot2)

# Welch Two Sample t-test
t_test_result <- t.test(exam_score ~ learning_group, data=df)

t_test_result

# Extract results
t_test_result$estimate
t_test_result$statistic
t_test_result$p.value
t_test_result$conf.int

# CDF Plot
plot(ecdf(df$exam_score[df$learning_group=="Passive"]),
     col="orange",
     lwd=2,
     main="CDF of Exam Scores by Learning Group",
     xlab="Exam Score",
     ylab="Cumulative Probability")

lines(ecdf(df$exam_score[df$learning_group=="Active"]),
      col="blue",
      lwd=2)

legend("bottomright",
       legend=c("Passive","Active"),
       col=c("orange","blue"),
       lwd=2)

# Engagement Groups
df$engagement_group <- ifelse(df$active_ratio==0,
                              "No Activity",
                              ifelse(df$active_ratio <= quantile(df$active_ratio[df$active_ratio>0],0.33,na.rm=TRUE),
                                     "Low",
                                     ifelse(df$active_ratio <= quantile(df$active_ratio[df$active_ratio>0],0.67,na.rm=TRUE),
                                            "Medium",
                                            "High")))

df$engagement_group <- factor(df$engagement_group,
                              levels=c("No Activity","Low","Medium","High"))

# Mean Score by Engagement Group
ggplot(df,
       aes(x=engagement_group,
           y=exam_score,
           fill=learning_group)) +
  stat_summary(fun=mean,
               geom="bar",
               position="dodge") +
  scale_fill_manual(values=c("Passive"="orange",
                             "Active"="blue")) +
  labs(title="Exam Score by Engagement Level and Learning Group",
       x="Engagement Group",
       y="Mean Exam Score",
       fill="Group") +
  theme_minimal()

