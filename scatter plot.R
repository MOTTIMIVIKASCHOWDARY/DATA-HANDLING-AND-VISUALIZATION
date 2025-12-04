# Load necessary library
library(ggplot2)
# Create a data frame
weight_height_data &lt;- data.frame(
Weight = c(60, 65, 70, 72, 75),
Height = c(170, 175, 168, 180, 178)
)
# Plot scatter plot
ggplot(weight_height_data, aes(x = Weight, y = Height)) +
geom_point(color = &quot;blue&quot;, size = 3) +
labs(title = &quot;Weight vs. Height&quot;,
x = &quot;Weight (kg)&quot;,
y = &quot;Height (cm)&quot;) +
theme_minimal()
