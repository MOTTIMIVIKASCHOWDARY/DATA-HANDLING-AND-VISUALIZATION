
if(!require(hexbin)) install.packages("hexbin")
library(hexbin)
library(ggplot2)

# Create data
Date <- as.Date(c("2023-01-01","2023-01-02","2023-01-03","2023-01-04","2023-01-05","2023-01-06","2023-01-07"))
Likes <- c(150, 200, 250, 300, 350, 400, 450)
Comments <- c(20, 25, 30, 35, 40, 45, 50)
Shares <- c(30, 35, 40, 45, 50, 55, 60)

df <- data.frame(Date, Likes, Comments, Shares)

# Hexbin plot: Likes vs Comments
ggplot(df, aes(x=Likes, y=Comments)) +
  geom_hex(bins=10) +
  labs(title="Hexbin Plot: Likes vs Comments Engagement",
       x="Likes",
       y="Comments") +
  theme_minimal()
