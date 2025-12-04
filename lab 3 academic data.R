# Load required libraries
library(plotly)

# Data Preparation
student <- c("A", "B", "C", "D", "E")
science_score <- c(78, 85, 80, 75, 82)
math_score <- c(85, 72, 90, 78, 88)
attendance <- c(95, 92, 98, 85, 93)

# 1. Relationship explanation (console)
cat("Science scores may be influenced by both math scores and attendance percentage:\n")
cat("- Higher math scores may correlate with higher science scores, indicating overall academic strength.\n")
cat("- Higher attendance often reflects greater engagement, potentially leading to better scores.\n")

# 2. 3D Scatter Plot: Math Score vs Science Score vs Attendance
scatter_plot <- plot_ly(
  x = ~math_score,
  y = ~science_score,
  z = ~attendance,
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6),
  text = ~paste("Student:", student)
) %>%
  layout(
    title = "3D Scatter Plot: Math Score, Science Score, Attendance",
    scene = list(
      xaxis = list(title = "Math Score"),
      yaxis = list(title = "Science Score"),
      zaxis = list(title = "Attendance (%)")
    )
  )

# 3. Correlation discussion (console)
cat("Correlation: The 3D plot allows visual detection of any pattern linking higher attendance and math scores to higher science scores. Look for clusters and outliers.\n")

# 4. 3D Surface Plot (interpolated/fitted)
math_grid <- seq(min(math_score), max(math_score), length.out = 5)
att_grid <- seq(min(attendance), max(attendance), length.out = 5)
# Simple interpolation model for demonstration
science_interp <- outer(math_grid, att_grid, 
                        function(ms, att) mean(science_score) + 0.15 * (ms - mean(math_score)) + 0.2 * (att - mean(attendance)))

surface_plot <- plot_ly(
  x = math_grid,
  y = att_grid,
  z = science_interp,
  type = "surface"
) %>%
  layout(
    title = "3D Surface Plot: Science Score vs Math Score & Attendance",
    scene = list(
      xaxis = list(title = "Math Score"),
      yaxis = list(title = "Attendance (%)"),
      zaxis = list(title = "Science Score")
    )
  )

# 5. Separate 3D Comparison Plots
# Science Score vs Math Score (colored by attendance)
science_math_plot <- plot_ly(
  x = ~math_score,
  y = ~science_score,
  z = ~rep(0, length(math_score)),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6, color = ~attendance),
  text = ~paste("Student:", student, "<br>Attendance:", attendance)
) %>%
  layout(
    title = "Science Score vs Math Score (colored by Attendance)",
    scene = list(
      xaxis = list(title = "Math Score"),
      yaxis = list(title = "Science Score"),
      zaxis = list(title = "")
    )
  )

# Science Score vs Attendance (colored by math score)
science_att_plot <- plot_ly(
  x = ~attendance,
  y = ~science_score,
  z = ~rep(0, length(attendance)),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6, color = ~math_score),
  text = ~paste("Student:", student, "<br>Math Score:", math_score)
) %>%
  layout(
    title = "Science Score vs Attendance (colored by Math Score)",
    scene = list(
      xaxis = list(title = "Attendance (%)"),
      yaxis = list(title = "Science Score"),
      zaxis = list(title = "")
    )
  )

# Show plots
scatter_plot
surface_plot
science_math_plot
science_att_plot
