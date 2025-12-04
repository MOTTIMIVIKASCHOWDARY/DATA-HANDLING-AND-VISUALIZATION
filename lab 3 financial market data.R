# Load required libraries
library(plotly)

# Data Preparation
date <- as.Date(c("2023-01-01", "2023-01-02", "2023-01-03", "2023-01-04", "2023-01-05"))
stock_price <- c(100, 102, 98, 105, 108)
volume_traded <- c(2.5, 3.0, 2.2, 2.8, 3.5)
market_cap <- c(500, 510, 490, 525, 540)

# 1. Relationship explanation
cat("Stock price usually affects both volume traded and market capitalization:\n")
cat("- Volume traded may spike when stock price changes significantly (due to buying/selling interest).\n")
cat("- Market capitalization is calculated as stock price × total shares outstanding, so it moves directly with stock price.\n")

# 2. 3D Scatter Plot
scatter_plot <- plot_ly(
  x = ~stock_price, 
  y = ~volume_traded, 
  z = ~market_cap,
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6),
  text = ~paste("Date:", date)
) %>%
  layout(
    title = "3D Scatter Plot: Stock Price vs Volume Traded vs Market Cap",
    scene = list(
      xaxis = list(title = "Stock Price ($)"),
      yaxis = list(title = "Volume Traded (millions)"),
      zaxis = list(title = "Market Cap ($ millions)")
    )
  )

# 3. Clustering/Outliers observation
cat("Clustering/outliers: Visually inspect the scatter plot for groupings or isolated points.\n")

# 4. 3D Surface Plot (interpolated)
market_cap_interp <- outer(stock_price, volume_traded, function(sp, vt) mean(market_cap) + (sp - mean(stock_price)) * 2 + (vt - mean(volume_traded)) * 5)
surface_plot <- plot_ly(
  x = stock_price, 
  y = volume_traded, 
  z = market_cap_interp,
  type = "surface"
) %>%
  layout(
    title = "3D Surface Plot: Market Cap changes with Stock Price & Volume Traded",
    scene = list(
      xaxis = list(title = "Stock Price ($)"),
      yaxis = list(title = "Volume Traded (millions)"),
      zaxis = list(title = "Market Cap ($ millions)")
    )
  )

# 5. Separate 3D Comparisons
# Stock Price vs Volume Traded
stock_volume_plot <- plot_ly(
  x = ~stock_price, 
  y = ~volume_traded,
  z = ~rep(0, length(stock_price)),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6),
  text = ~paste("Date:", date)
) %>%
  layout(
    title = "Stock Price vs Volume Traded",
    scene = list(
      xaxis = list(title = "Stock Price ($)"),
      yaxis = list(title = "Volume Traded (millions)"),
      zaxis = list(title = "")
    )
  )

# Stock Price vs Market Cap
stock_mcap_plot <- plot_ly(
  x = ~stock_price, 
  y = ~market_cap,
  z = ~rep(0, length(stock_price)),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6),
  text = ~paste("Date:", date)
) %>%
  layout(
    title = "Stock Price vs Market Cap",
    scene = list(
      xaxis = list(title = "Stock Price ($)"),
      yaxis = list(title = "Market Cap ($ millions)"),
      zaxis = list(title = "")
    )
  )

# Show plots
scatter_plot
surface_plot
stock_volume_plot
stock_mcap_plot
