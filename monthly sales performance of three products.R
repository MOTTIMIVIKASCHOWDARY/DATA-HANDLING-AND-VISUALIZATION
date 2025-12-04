# R Program for Violin Plot: Monthly Sales Performance of Three Products

# Load necessary libraries
library(ggplot2)
library(reshape2)

# Create data
Month <- c("Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov")
Product_A <- c(500, 600, 700, 800, 750, 850, 900, 950, 1000, 1050, 1100)
Product_B <- c(300, 320, 350, 400, 420, 450, 480, 500, 550, 580, 600)
Product_C <- c(200, 250, 300, 350, 400, 420, 450, 470, 500, 530, 550)

df <- data.frame(Month, Product_A, Product_B, Product_C)

# Melt data for ggplot
df_melt <- melt(df, id.vars = "Month", variable.name = "Product", value.name = "Sales")

# Violin plot
ggplot(df_melt, aes(x=Product, y=Sales, fill=Product)) +
  geom_violin(trim=FALSE, alpha=0.7) +
  geom_jitter(width=0.15, size=2, alpha=0.6) +
  labs(title="Monthly Sales Performance of Products (Violin Plot)",
       x="Product",
       y="Sales") +
  theme_minimal()
