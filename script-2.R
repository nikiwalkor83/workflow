library(tidyverse)

diamonds_plot <- diamonds |>
	filter(price <= 5000) |>
	ggplot(aes(x = cut, y = price, fill = cut)) +
	geom_violin(alpha = 0.8, trim = FALSE, color = "white") +
	geom_boxplot(width = 0.12, fill = "white", color = "grey20", outlier.shape = NA) +
	scale_fill_viridis_d(option = "D", end = 0.9) +
	labs(
		title = "Diamond Prices by Cut Quality",
		subtitle = "The shape of each violin shows the distribution of diamonds priced below $5,000",
		x = "Cut quality",
		y = "Price (USD)",
		fill = "Cut"
	) +
	theme_minimal(base_size = 13) +
	theme(
		plot.title = element_text(face = "bold", size = 18),
		plot.subtitle = element_text(color = "grey40"),
		legend.position = "none",
		panel.grid.minor = element_blank()
	)

ggsave("diamonds-2.png", diamonds_plot, width = 10, height = 7, dpi = 300)