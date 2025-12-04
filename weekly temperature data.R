# R Program to Visualize Weekly Temperatures for Three Cities

# Create data
Week <- as.Date(c("2023-01-01","2023-01-01","2023-01-01",
                  "2023-01-08","2023-01-08","2023-01-08",
                  "2023-01-15","2023-01-15","2023-01-15"))
City <- c("New York","Los Angeles","Chicago",
          "New York","Los Angeles","Chicago",
          "New York","Los Angeles","Chicago")
Temperature <- c(-2, 15, -5, 0, 17, -3, 2, 18, -2)

library(ggplot2)

# Combine into a data frame
df <- data.frame(Week, City, Temperature)

# Line plot with multiple lines
ggplot(df, aes(x=Week, y=Temperature, color=City, group=City)) +
  geom_line(size=1) +
  geom_point(size=2) +
  labs(title="Weekly Average Temperatures (℃)",
       x="Week",
       y="Average Temperature (℃)",
       color="City") +
  theme_minimal()
