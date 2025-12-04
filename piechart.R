# Create a data frame

market_share_data <- data.frame(
  Company=c("A","'B","C","D"),
  Market_Share = c(20, 30, 25, 25)
  
)

# Plot pie chart
ggplot(market_share_data, aes(x ="", y = Market_Share, fill = Company)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y") +
  labs(title = "Market Share by Company",
       X= NULL,
       
       y = NULL) +
  theme_void() +
  
  theme(legend.position = "right")