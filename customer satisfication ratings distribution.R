# R program for Stacked Bar Plot: Customer Satisfaction Survey Results

# Load required library
library(ggplot2)

# Create data
Category <- c("Product Quality", "Customer Service", "Value for Money")
Very_Dissatisfied <- c(5, 10, 8)
Dissatisfied <- c(15, 20, 12)
Neutral <- c(25, 30, 28)
Satisfied <- c(35, 25, 32)
Very_Satisfied <- c(20, 15, 20)

df <- data.frame(
  Category,
  Very_Dissatisfied,
  Dissatisfied,
  Neutral,
  Satisfied,
  Very_Satisfied
)

# Reshape data for ggplot2 (long format)
df_long <- reshape2::melt(df, id.vars="Category",
                          variable.name="Rating",
                          value.name="Count")

# Stacked bar plot
ggplot(df_long, aes(x=Category, y=Count, fill=Rating)) +
  geom_bar(stat="identity") +
  labs(title="Customer Satisfaction Ratings Distribution",
       x="Category",
       y="Number of Responses",
       fill="Satisfaction Level") +
  theme_minimal()
