\# 📊 Impact of Active and Passive Learning Engagement on Student Comprehension



> A data driven statistical analysis investigating how student engagement influences academic performance using the Open University Learning Analytics Dataset (OULAD).



!\[R](https://img.shields.io/badge/R-276DC3?style=for-the-badge\&logo=r\&logoColor=white)

!\[Statistics](https://img.shields.io/badge/Statistical%20Modelling-blue?style=for-the-badge)

!\[Data Science](https://img.shields.io/badge/Data%20Science-Analytics-success?style=for-the-badge)



\---



\# 📖 Project Overview



Student engagement is one of the strongest indicators of academic success, but not all learning activities contribute equally to student performance.



This project investigates whether students who participate more actively in learning activities achieve significantly higher exam scores than students who mainly consume learning materials passively.



Using the \*\*Open University Learning Analytics Dataset (OULAD)\*\*, this study combines descriptive, inferential and predictive analytics to evaluate the relationship between learning engagement and student performance.



This project was completed for the \*\*Theory and Practices in Statistical Modelling\*\* module at \*\*SLIIT\*\*.



\---



\# 🎯 Research Question



> \*\*Do students with higher active learning engagement achieve higher exam scores?\*\*



\---



\# Objectives



\- Measure student engagement using learning activity data.

\- Create an engagement metric based on active participation.

\- Compare exam performance between active and passive learners.

\- Test whether observed differences are statistically significant.

\- Build a predictive model to estimate exam scores from engagement.



\---



\# Dataset



\*\*Dataset:\*\* Open University Learning Analytics Dataset (OULAD)



The dataset contains information about



\- Student assessment scores

\- Virtual Learning Environment (VLE) interactions

\- Student activity logs

\- Student demographic information



For this project, the analysis focused on:



| Variable | Description |

|-----------|-------------|

| Active Clicks | Student interactions requiring participation |

| Passive Clicks | Content viewing activities |

| Active Ratio | Active Clicks / (Active + Passive Clicks) |

| Exam Score | Final student assessment score |



\---



\# Methodology



\## 1. Data Cleaning



The dataset was cleaned before analysis by



\- Removing duplicate student IDs

\- Removing blank and summary rows

\- Handling missing values

\- Ensuring numeric data types

\- Validating exam scores (0–100)

\- Validating Active Ratio (0–1)



\---



\## 2. Feature Engineering



A new engagement metric was created.



\### Active Ratio



```

Active Ratio =

Active Clicks

\-------------------------

Active Clicks + Passive Clicks

```



This value ranges between \*\*0 and 1\*\*.



Higher values indicate greater active engagement.



\---



\## 3. Student Classification



Instead of using a fixed threshold, students were divided using the \*\*median Active Ratio\*\*.



```

Median Active Ratio = 0.8477412

```



Students were classified as



\- \*\*Active Learner (1)\*\* → Active Ratio ≥ Median

\- \*\*Passive Learner (0)\*\* → Active Ratio < Median



This produced two equally sized groups.



| Group | Students |

|--------|----------|

| Passive | 1863 |

| Active | 1863 |



Using the median prevents one group from becoming much larger than the other and produces balanced comparisons.



\---



\# Descriptive Analytics



The following analyses were performed.



\### Dependent Variable



\- Histogram

\- Boxplot



to understand the distribution of exam scores.



\### Independent Variable



\- Histogram

\- Density Plot



to examine the distribution of Active Ratio.



\### Group Comparisons



\- Scatter Plot

\- Mean Bar Chart



to compare Active and Passive learners.



\---



\# Inferential Analytics



A \*\*Welch Two-Sample t-test\*\* was performed.



\## Hypotheses



\### Null Hypothesis (H₀)



The mean exam score is the same for Active and Passive learners.



\### Alternative Hypothesis (H₁)



Active learners achieve higher mean exam scores.



\---



\## Results



| Statistic | Value |

|-----------|-------|

| Passive Mean | \*\*72.14\*\* |

| Active Mean | \*\*78.70\*\* |

| t-statistic | \*\*-16.99\*\* |

| p-value | \*\*2.45 × 10⁻⁶²\*\* |



\### Conclusion



The p-value is far below 0.001.



Therefore,



✅ Reject the null hypothesis.



Students with higher active engagement achieve significantly higher exam scores.



\---



\# Predictive Analytics



A simple linear regression model was developed.



```

Exam Score = β₀ + β₁(Active Ratio) + ε

```



Purpose



\- Predict exam performance

\- Quantify the effect of active engagement

\- Understand how increasing engagement changes expected exam scores



The regression model showed a positive relationship between Active Ratio and Exam Score.



\---



\# Key Findings



\- Students with higher active engagement consistently achieved higher exam scores.

\- Active Ratio is a meaningful indicator of student performance.

\- Statistical testing confirmed that the difference between learner groups is significant.

\- Regression analysis demonstrated that Active Ratio is a useful predictor of exam performance.



\---



\# Technologies Used



\- R

\- RStudio

\- ggplot2

\- dplyr

\- Statistical Modelling

\- Welch Two Sample t-test

\- Linear Regression

\- Data Visualization



\---



\# Project Structure



```

├── data/

│   ├── raw\_data.zip

│   └── cleaned\_data.csv

│

├── R\_scripts/

│   ├── 01\_data\_cleaning.R

│   ├── 02\_descriptive\_analysis.R

│   ├── 03\_inferential\_analysis.R

│   ├── 04\_predictive\_analysis.R

│   └── 05\_visualizations.R

│

├── presentation/

│   └── Final Presentation.pdf

│

├── figures/

│   ── histogram\_exam\_score.png          

│   ── boxplot\_exam\_score.png            

│   ── histogram\_active\_ratio.png        

│   ── density\_active\_ratio.png          

│   ── scatter\_learner\_type.png          

│   ── mean\_exam\_score\_bar.png           

│   ── cdf\_exam\_scores.png               

│   ── engagement\_bar\_chart.png         

│   ── regression\_plot.png               

│   ── predicted\_scores\_plot.png

│

├── README.md

```



\---



\# Results Summary



| Analysis | Outcome |

|-----------|----------|

| Descriptive Analytics | Examined score and engagement distributions |

| Inferential Analytics | Significant difference between Active and Passive learners |

| Predictive Analytics | Active Ratio positively predicts Exam Score |



\---



\# Future Improvements



\- Include additional demographic variables.

\- Explore multiple regression models.

\- Apply machine learning algorithms.

\- Predict student success earlier in the semester.

\- Build an interactive dashboard using Shiny.



\---



\# Presentation



The final presentation used for this study is included in this repository. It summarizes the research background, methodology, statistical analysis, results, and conclusions. :contentReference\[oaicite:0]{index=0}



\---



\# Team



\*\*The Predictors\*\*



\- H.P.I.J. Caldera

\- K.C. Wettasinghe

\- P.N. Lahandasinghe

\- N.H.D. Uthpala



\---



\# Academic Context



This project was completed as part of the \*\*Theory and Practices in Statistical Modelling\*\* module at Sri Lanka Institute of Information Technology (SLIIT).

The repository is shared for educational and portfolio purposes.



\---







