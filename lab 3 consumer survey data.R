# Load required libraries
library(plotly)

# Data Preparation
product <- c("A", "B", "C", "D", "E")
price <- c(50, 70, 60, 45, 55)
rating <- c(4.2, 3.8, 4.0, 4.5, 3.9)
age_group <- c("25-35", "35-45", "18-25", "45-55", "25-35")

# Convert age groups to numeric for plotting
age_group_numeric <- as.numeric(factor(age_group, 
                                       levels = c("18-25", "25-35", "35-45", "45-55")))

# 1. Relationship explanation (console)
cat("Product ratings may reflect preferences for price and distinct age groups.\n")
cat("- Younger age groups might rate lower-priced products higher, older groups may have different preferences.\n")
cat("- Price may affect perception of quality or value, influencing ratings.\n")

# 2. 3D Scatter Plot: Price vs Rating vs Age Group
scatter_plot <- plot_ly(
  x = ~price,
  y = ~rating,
  z = ~age_group_numeric,
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6),
  text = ~paste("Product:", product, "<br>Age Group:", age_group)
) %>%
  layout(
    title = "3D Scatter Plot: Price vs Rating vs Age Group",
    scene = list(
      xaxis = list(title = "Price ($)"),
      yaxis = list(title = "Rating (out of 5)"),
      zaxis = list(title = "Age Group (numeric)")
    )
  )

# 3. Correlation discussion (console)
cat("Correlation: Look for any trend along age group axis, and whether high/low prices align with high/low ratings.\n")

# 4. 3D Surface Plot (interpolated/fitted)
# Create a grid for price and age group
price_grid <- seq(min(price), max(price), length.out = 5)
age_num_grid <- seq(min(age_group_numeric), max(age_group_numeric), length.out = 4)
# Create Z values by simple interpolation (for illustration)
rating_interp <- outer(price_grid, age_num_grid, 
                       function(pr, ag) mean(rating) + 0.02 * (pr - mean(price)) + 0.1 * (ag - mean(age_group_numeric)))

surface_plot <- plot_ly(
  x = price_grid,
  y = age_num_grid,
  z = rating_interp,
  type = "surface"
) %>%
  layout(
    title = "3D Surface Plot: Rating vs Price & Age Group",
    scene = list(
      xaxis = list(title = "Price ($)"),
      yaxis = list(title = "Age Group (numeric)"),
      zaxis = list(title = "Rating (out of 5)")
    )
  )

# 5. Separate 3D Comparison Plots
# Rating vs Price (colored by age group)
rating_price_plot <- plot_ly(
  x = ~price,
  y = ~rating,
  z = ~rep(0, length(price)),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6, color = ~age_group_numeric),
  text = ~paste("Product:", product, "<br>Age Group:", age_group)
) %>%
  layout(
    title = "Rating vs Price (colored by Age Group)",
    scene = list(
      xaxis = list(title = "Price ($)"),
      yaxis = list(title = "Rating"),
      zaxis = list(title = "")
    )
  )

# Rating vs Age Group (colored by price)
rating_age_plot <- plot_ly(
  x = ~age_group_numeric,
  y = ~rating,
  z = ~rep(0, length(age_group_numeric)),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6, color = ~price),
  text = ~paste("Product:", product, "<br>Price:", price)
) %>%
  layout(
    title = "Rating vs Age Group (colored by Price)",
    scene = list(
      xaxis = list(title = "Age Group (numeric)"),
      yaxis = list(title = "Rating"),
      zaxis = list(title = "")
    )
  )

# Show plots
scatter_plot
surface_plot
rating_price_plot
rating_age_plot
