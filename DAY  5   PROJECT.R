# Load necessary libraries
library(tidyverse)
library(reshape2)
library(ggplot2)
library(gridExtra)
library(plotly)

# ----- Load Data -----
store_sales <- data.frame(
  Store_ID = 1:48,
  Region = rep(c("North", "South", "East", "West"), 12),
  Month = rep(month.name, each = 4),
  Total_Sales = c(10000,15000,12000,13000,9000,16000,14000,11000,11000,17000,13000,15000,
                  12000,18000,16000,14000,13000,19000,15000,16000,14000,20000,17000,15000,
                  15000,21000,16000,14000,16000,22000,13000,15000,12000,18000,16000,14000,
                  13000,19000,15000,16000,14000,20000,17000,15000,15000,21000,16000,14000),
  Number_Of_Customers = c(500,700,600,650,450,800,700,550,550,850,650,750,
                          600,900,800,700,650,950,750,800,700,1000,850,750,
                          750,1050,800,700,800,1100,650,750,600,900,800,700,
                          650,950,750,800,700,1000,850,750,750,1050,800,700),
  Average_Transaction_Value = rep(20, 48)
)

# ----- Data Cleaning -----
store_sales$Region <- factor(store_sales$Region, levels = c("North", "South", "East", "West"))
store_sales$Month <- factor(store_sales$Month, levels = month.name)

# ----- Data Processing -----
regional_monthly_sales <- store_sales %>%
  group_by(Region, Month) %>%
  summarise(
    Total_Sales = sum(Total_Sales),
    Num_Customers = sum(Number_Of_Customers),
    Avg_Transaction = mean(Average_Transaction_Value),
    .groups = 'drop'
  )

monthly_sales <- store_sales %>%
  group_by(Month) %>%
  summarise(
    Total_Sales = sum(Total_Sales),
    Num_Customers = sum(Number_Of_Customers),
    .groups = 'drop'
  )

region_sales <- store_sales %>%
  group_by(Region) %>%
  summarise(
    Total_Sales = sum(Total_Sales),
    Num_Customers = sum(Number_Of_Customers),
    .groups = 'drop'
  )

# ----- Statistical Analysis -----
mean_trans <- mean(store_sales$Average_Transaction_Value)
median_trans <- median(store_sales$Average_Transaction_Value)
sd_trans <- sd(store_sales$Average_Transaction_Value)
cat("Mean, Median, SD of Average Transaction Value:", mean_trans, median_trans, sd_trans, "\n")

# ----- Visualization -----
# 1. Total Sales by Region
p1 <- ggplot(region_sales, aes(x = Region, y = Total_Sales, fill = Region)) +
  geom_bar(stat = "identity") +
  theme_minimal() +
  ggtitle("Total Sales by Region")

# 2. Monthly Sales Trend
p2 <- ggplot(monthly_sales, aes(x = Month, y = Total_Sales, group = 1)) +
  geom_line(color = "blue") +
  geom_point() +
  theme_minimal() +
  ggtitle("Monthly Total Sales Trend")

# 3. Total Customers by Month
p3 <- ggplot(monthly_sales, aes(x = Month, y = Num_Customers, group = 1)) +
  geom_line(color = "red") +
  geom_point() +
  theme_minimal() +
  ggtitle("Monthly Number of Customers")

# 4. Region-wise Monthly Sales
p4 <- ggplot(store_sales, aes(x = Month, y = Total_Sales, color = Region, group = Region)) +
  geom_line() +
  theme_minimal() +
  ggtitle("Region-wise Monthly Sales")

# 5. Average Transaction Value Trend
p5 <- ggplot(store_sales, aes(x = Month, y = Average_Transaction_Value, color = Region, group = Region)) +
  geom_line() +
  theme_classic() +
  ggtitle("Average Transaction Value Trend")

# 6. Heatmap: Regions vs Months (Total Sales)
heatmap_df <- reshape2::dcast(regional_monthly_sales, Region ~ Month, value.var = "Total_Sales")
heatmap_matrix <- as.matrix(heatmap_df[ , -1])
rownames(heatmap_matrix) <- heatmap_df$Region

p6 <- ggplot(reshape2::melt(heatmap_matrix), aes(Var2, Var1, fill = value)) +
  geom_tile() +
  scale_fill_viridis_c() +
  labs(x = "Month", y = "Region", fill = "Total Sales") +
  ggtitle("Heatmap: Total Sales by Region and Month") +
  theme_minimal()

# 7. Boxplot: Sales per region
p7 <- ggplot(store_sales, aes(x = Region, y = Total_Sales)) +
  geom_boxplot() +
  theme_minimal() +
  ggtitle("Boxplot of Total Sales per Region")

# 8. Boxplot: Number of customers per region
p8 <- ggplot(store_sales, aes(x = Region, y = Number_Of_Customers)) +
  geom_boxplot() +
  theme_minimal() +
  ggtitle("Boxplot of Number of Customers per Region")

# 9. Scatter: Total Sales vs Customers
p9 <- ggplot(store_sales, aes(x = Number_Of_Customers, y = Total_Sales, color = Region)) +
  geom_point(size = 3) +
  theme_light() +
  ggtitle("Scatter Plot: Total Sales vs Customers")

# 10. Pie chart: Sales by region
p10 <- ggplot(region_sales, aes(x = "", y = Total_Sales, fill = Region)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y") +
  theme_void() +
  ggtitle("Sales Distribution by Region")

# 11. Region-based customers over months
p11 <- ggplot(store_sales, aes(x = Month, y = Number_Of_Customers, color = Region, group = Region)) +
  geom_line() +
  ggtitle("Number of Customers by Region Over Months") +
  theme_minimal()

# 12. 3D Plot using plotly: Sales, Customers, Region
plot_ly(
  store_sales, x = ~Region, y = ~Number_Of_Customers, z = ~Total_Sales, color = ~Region,
  type = "scatter3d", mode = "markers", marker = list(size = 5)
) %>%
  layout(title = "3D Scatter Plot: Sales, Customers, Region")

# 13. Sales Trendline (linear regression)
store_sales$Month_Num <- as.numeric(store_sales$Month)
sales_lm <- lm(Total_Sales ~ Month_Num, data = store_sales)

p13 <- ggplot(store_sales, aes(x = Month_Num, y = Total_Sales)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE, color = "blue") +
  scale_x_continuous(breaks = 1:12, labels = month.name) +
  labs(x = "Month", y = "Total Sales") +
  ggtitle("Sales Trendline (Linear Regression)")

# 14. Faceted region sales by month
p14 <- ggplot(store_sales, aes(x = Month, y = Total_Sales, fill = Region)) +
  geom_bar(stat = "identity", position = "dodge") +
  facet_wrap(~Region, nrow = 2) +
  theme_minimal() +
  ggtitle("Faceted Sales by Region and Month")

# 15-25: Additional plots per region (sales, customers, avg transaction value)
plots <- list(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p13, p14)
count <- length(plots)

for (region in levels(store_sales$Region)) {
  region_data <- filter(store_sales, Region == region)
  
  # Monthly sales bar plot per region
  p <- ggplot(region_data, aes(x = Month, y = Total_Sales)) +
    geom_bar(stat = "identity", fill = rainbow(4)[which(levels(store_sales$Region) == region)]) +
    labs(title = paste("Monthly Sales -", region), x = "Month", y = "Total Sales") +
    theme_minimal()
  
  plots <- append(plots, list(p))
  count <- count + 1
  
  # Monthly customers bar plot per region
  p <- ggplot(region_data, aes(x = Month, y = Number_Of_Customers)) +
    geom_bar(stat = "identity", fill = rainbow(4)[which(levels(store_sales$Region) == region)]) +
    labs(title = paste("Monthly Customers -", region), x = "Month", y = "Number Of Customers") +
    theme_minimal()
  
  plots <- append(plots, list(p))
  count <- count + 1
  
  # Average Transaction Value line plot per region
  p <- ggplot(region_data, aes(x = Month, y = Average_Transaction_Value, group = 1)) +
    geom_line(color = rainbow(4)[which(levels(store_sales$Region) == region)]) +
    labs(title = paste("Avg Transaction Value Trend -", region), x = "Month", y = "Avg Transaction Value") +
    theme_minimal()
  
  plots <- append(plots, list(p))
  count <- count + 1
}

# Display first 25 plots in grid (optional)
grid.arrange(grobs = plots[1:25], ncol = 5)
