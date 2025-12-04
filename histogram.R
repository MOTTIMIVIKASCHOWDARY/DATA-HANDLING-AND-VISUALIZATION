  # Create a data frame
  
  age_data <- data.frame(
    
    Age = c(25, 30, 35, 40, 45, 50, 55, 60, 65, 70)
    
  )
  
  # Plot histogram
  
  ggplot(age_data, aes(x = Age)) +
    geom_histogram(binwidth = 4, fill = "purple", color = "black", alpha = 0.5) +
    labs(title = "Age Distribution",
         x="Age",
         
         y ="Frequency") +
    theme_minimal()