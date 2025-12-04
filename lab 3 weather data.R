# Load required libraries
library(plotly)

# Input weather data
date <- as.Date(c("2023-01-01", "2023-01-02", "2023-01-03", "2023-01-04", "2023-01-05"))
temperature <- c(10, 12, 8, 15, 14)
humidity <- c(75, 70, 80, 65, 72)
wind_speed <- c(15, 12, 18, 20, 16)

weather_df <- data.frame(date, temperature, humidity, wind_speed)

# 1. How does temperature vary with humidity and wind speed over the recorded dates?
plot(weather_df$date, weather_df$temperature, type="b",
     xlab="Date", ylab="Temperature (C)", main="Temperature Over Time")

# 2. Visualize relationship between wind speed and humidity, with temperature as third dimension
plot_ly(weather_df, x = ~wind_speed, y = ~humidity, z = ~temperature,
        type = 'scatter3d', mode = 'markers',
        marker = list(size=5, color=~temperature, colorscale='Viridis'),
        text = ~paste('Date:', date)) %>%
  layout(title="Wind Speed vs Humidity vs Temperature")

# 3. Pattern between Temperature, Humidity, Wind Speed
pairs(weather_df[,c("temperature", "humidity", "wind_speed")],
      main="Pairs Plot: Temperature, Humidity, Wind Speed")

# 4. 3D Surface plot: temperature with humidity and wind speed
# As there are only 5 data points, we interpolate grid for demonstration
library(akima)
interp_result <- with(weather_df, akima::interp(humidity, wind_speed, temperature, duplicate="mean"))
plot_ly(x = interp_result$x, y = interp_result$y, z = interp_result$z, type = "surface") %>%
  layout(title="Temperature Surface with Humidity and Wind Speed")

# 5. 3D plots: Temperature vs Humidity and Temperature vs Wind Speed
# Temperature vs Humidity (scatter3d)
plot_ly(weather_df, x = ~humidity, y = ~temperature, z = ~wind_speed,
        type = 'scatter3d', mode = 'markers',
        marker = list(size=5, color=~wind_speed, colorscale='Cividis'),
        text = ~paste('Date:', date)) %>%
  layout(title="Temperature vs Humidity & Wind Speed")

# Temperature vs Wind Speed (scatter3d)
plot_ly(weather_df, x = ~wind_speed, y = ~temperature, z = ~humidity,
        type = 'scatter3d', mode = 'markers',
        marker = list(size=5, color=~humidity, colorscale='Plasma'),
        text = ~paste('Date:', date)) %>%
  layout(title="Temperature vs Wind Speed & Humidity")
