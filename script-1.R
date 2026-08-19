library(tidyverse)

result <- sum(1:10)
print(result)

diamonds_plot <- diamonds |>
	filter(carat <= 2.5) |>
	ggplot(aes(x = carat, y = price, color = cut)) +
	geom_point(alpha = 0.25, size = 1) +
	geom_smooth(se = FALSE, linewidth = 1.1) +
	scale_color_viridis_d(option = "C", end = 0.9) +
	labs(
		title = "How Carat Weight Shapes Diamond Prices",
		subtitle = "Diamonds up to 2.5 carats, colored by cut quality",
		x = "Carat weight",
		y = "Price (USD)",
		color = "Cut"
	) +
	theme_minimal(base_size = 13) +
	theme(
		plot.title = element_text(face = "bold", size = 18),
		plot.subtitle = element_text(color = "grey40"),
		legend.position = "bottom",
		panel.grid.minor = element_blank()
	)

ggsave("diamonds-1.png", diamonds_plot, width = 10, height = 7, dpi = 300)