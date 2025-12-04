# Create a data frame

weights_data <- data.frame(
  Weight = c(60, 65, 70, 75, 80, 85, 90, 95, 100)
  
)

# Plot density plot
ggplot(weights_data, aes(x = Weight)) +
  geom_density(fill = "lightblue") +
  labs(title = "Density Plot of Weights",
       x= "Weight (kg)",
       y = "Density") +
  theme_minimal(