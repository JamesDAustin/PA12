# PA12.R
# James Davon Austin
# 12/07/2026
# Analyzes fuel efficiency by engine displacement and cylinders

library(ggplot2)

# Convert cylinders to a factor for discrete grouping
mtcars$cyl <- factor(mtcars$cyl)

# Create line plot of engine displacement vs. fuel efficiency
p <- ggplot(mtcars, aes(x = disp, y = mpg, group = cyl, color = cyl)) +
  geom_line(alpha = 0.8) +
  labs(
    title = "Fuel Efficiency vs. Engine Displacement by Cylinders",
    subtitle = "1974 Motor Trend US magazine vehicle data",
    x = "Engine Displacement (cu. in.)",
    y = "Fuel Efficiency (mpg)",
    caption = "Source: mtcars dataset"
  ) +
  scale_color_discrete(name = "Cylinders") +
  theme_minimal() +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold", hjust = 0.5),
    plot.subtitle = element_text(hjust = 0.5)
  )

# Display and save the plot as a PNG file
p
ggsave("fuel_efficiency_plot.png", plot = p, width = 8, height = 5)
