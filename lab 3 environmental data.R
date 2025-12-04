# Load required libraries
library(plotly)

# Data Preparation
location <- c("A", "B", "C", "D", "E")
temperature <- c(15, 20, 18, 12, 17)
humidity <- c(65, 70, 68, 60, 72)
co2 <- c(400, 450, 420, 380, 430)

# 1. Relationship explanation (console)
cat("CO2 levels may be influenced by both temperature and humidity:\n")
cat("- Higher temperature can sometimes lead to increased CO2 (due to more respiration or emissions), but may depend on context.\n")
cat("- Humidity affects plant photosynthesis and local CO2 uptake.\n")

# 2. 3D Scatter Plot: Temperature vs Humidity vs CO2
scatter_plot <- plot_ly(
  x = ~temperature,
  y = ~humidity,
  z = ~co2,
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6),
  text = ~paste("Location:", location)
) %>%
  layout(
    title = "3D Scatter Plot: Temperature, Humidity, CO2 Levels",
    scene = list(
      xaxis = list(title = "Temperature (C)"),
      yaxis = list(title = "Humidity (%)"),
      zaxis = list(title = "CO2 Levels (ppm)")
    )
  )

# 3. Spatial pattern discussion (console)
cat("Spatial pattern: The 3D plot reveals if locations with similar temperature and humidity have similar CO2 levels or show outliers.\n")

# 4. 3D Surface Plot (interpolated/fitted)
# Create a grid for temperature and humidity
temp_grid <- seq(min(temperature), max(temperature), length.out = 5)
hum_grid <- seq(min(humidity), max(humidity), length.out = 5)
# Simple interpolation of CO2 levels for demo purposes
co2_interp <- outer(temp_grid, hum_grid, 
                    function(tmp, hum) mean(co2) + 5 * (tmp - mean(temperature)) + 2 * (hum - mean(humidity)))

surface_plot <- plot_ly(
  x = temp_grid,
  y = hum_grid,
  z = co2_interp,
  type = "surface"
) %>%
  layout(
    title = "3D Surface Plot: CO2 vs Temperature & Humidity",
    scene = list(
      xaxis = list(title = "Temperature (C)"),
      yaxis = list(title = "Humidity (%)"),
      zaxis = list(title = "CO2 Levels (ppm)")
    )
  )

# 5. Separate 3D Comparison Plots
# CO2 vs Temperature (colored by humidity)
co2_temp_plot <- plot_ly(
  x = ~temperature,
  y = ~co2,
  z = ~rep(0, length(temperature)),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6, color = ~humidity),
  text = ~paste("Location:", location, "<br>Humidity:", humidity)
) %>%
  layout(
    title = "CO2 vs Temperature (colored by Humidity)",
    scene = list(
      xaxis = list(title = "Temperature (C)"),
      yaxis = list(title = "CO2 Levels (ppm)"),
      zaxis = list(title = "")
    )
  )

# CO2 vs Humidity (colored by temperature)
co2_hum_plot <- plot_ly(
  x = ~humidity,
  y = ~co2,
  z = ~rep(0, length(humidity)),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6, color = ~temperature),
  text = ~paste("Location:", location, "<br>Temperature:", temperature)
) %>%
  layout(
    title = "CO2 vs Humidity (colored by Temperature)",
    scene = list(
      xaxis = list(title = "Humidity (%)"),
      yaxis = list(title = "CO2 Levels (ppm)"),
      zaxis = list(title = "")
    )
  )

# Show plots
scatter_plot
surface_plot
co2_temp_plot
co2_hum_plot
