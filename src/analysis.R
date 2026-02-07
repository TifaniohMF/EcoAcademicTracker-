library(ggplot2)
library(tidyr)

# Charged data
data <- read.csv('results.csv')

# Transformed data with ggplot (format long)
data_long <- pivot_longer(data, cols = c("S","I","R"), names_to = "State", values_to = "Numbers")

# Create graph
p <- ggplot(data_long, aes(x = Days, y = Numbers, color = State)) + geom_line(size = 1.2) + scale_color_manual(values = c("S"="blue","I"="red","R"="green")) + theme_minimal() + labs(title = "Evolution of epidemic (Model SIR)", x = "Days", y = "Numbers individuals")

# Save graph
ggsave("epidemic_plot.png", p, width = 8, height = 5)
