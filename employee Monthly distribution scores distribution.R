# R Program: Histogram Plot for Employee Performance Evaluation

# Load library
library(ggplot2)

# Create data
Month <- c("Jan", "Jan", "Jan", "Feb", "Feb", "Feb", "Mar", "Mar", "Mar")
Employee <- c("A", "B", "C", "A", "B", "C", "A", "B", "C")
Score <- c(85, 90, 78, 88, 92, 80, 90, 94, 82)

df <- data.frame(Month, Employee, Score)

# Histogram plot (scores distribution by employee)
ggplot(df, aes(x=Score, fill=Employee)) +
  geom_histogram(binwidth=5, alpha=0.6, position="dodge") +
  labs(title="Employee Monthly Performance Scores Distribution",
       x="Performance Score",
       y="Count",
       fill="Employee") +
  theme_minimal()
