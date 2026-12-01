#------------------------------------#
# MB5370: Techniques in Marine Science 1
# Assessment 2 - Whale Migration
# Seasonal Humpback Whale Sightings
#------------------------------------#

# Data Import and Exploration ####

# Load required packages #
library(tidyverse)
library(here)


# Import whale occurrence data ####
whale_data <- read_tsv(here::here("data/occurrence.txt"))

# View the imported data
whale_data

# Explore the dataset structure ####
glimpse(whale_data)

# Check missing values in key variables ####
whale_data |>
  summarise(
    missing_dates = sum(is.na(eventDate)),
    missing_latitude = sum(is.na(decimalLatitude)),
    missing_longitude = sum(is.na(decimalLongitude)),
    missing_year = sum(is.na(year)),
    missing_month = sum(is.na(month)))

# Explore the geographic range of whale sightings ####
whale_data |>
  summarise(
    min_latitude = min(decimalLatitude, na.rm = TRUE),
    max_latitude = max(decimalLatitude, na.rm = TRUE),
    min_longitude = min(decimalLongitude, na.rm = TRUE),
    max_longitude = max(decimalLongitude, na.rm = TRUE))

# Plot whale sighting locations ####
ggplot(whale_data) +
  aes(x = decimalLongitude, y = decimalLatitude) +
  geom_point(alpha = 0.2, size = 0.5) +
  labs(
    x = "Longitude",
    y = "Latitude",
    title = "Humpback Whale Sightings in the South Pacific") +
  theme_minimal()

# Filter whale sightings near eastern Australia ####
whale_east_aus <- whale_data |>
  filter(
    decimalLatitude >= -45,
    decimalLatitude <= -10,
    decimalLongitude >= 145,
    decimalLongitude <= 160)

# Check how many sightings remain
nrow(whale_east_aus)

# Plot whale sightings near eastern Australia ####
ggplot(whale_east_aus) +
  aes(x = decimalLongitude, y = decimalLatitude) +
  geom_point(alpha = 0.2, size = 0.5) +
  labs(
    title = "Humpback Whale Sightings Along Eastern Australia",
    x = "Longitude",
    y = "Latitude") +
  coord_quickmap() +
  theme_minimal()

# Count whale sightings by month ####
monthly_sightings <- whale_east_aus |>
  group_by(month) |>
  summarise(
    n_sightings = n())

# View monthly sighting counts
monthly_sightings

# Plot monthly whale sighting counts ####
ggplot(monthly_sightings) +
  aes(x = month, y = n_sightings) +
  geom_col(fill = "steelblue") +
  scale_x_continuous(breaks = 1:12) +
  labs(
    title = "Monthly Humpback Whale Sightings",
    subtitle = "Eastern Australia",
    x = "Month",
    y = "Number of sighting records") +
  theme_minimal()

# Calculate mean sighting latitude by month ####
monthly_latitude <- whale_east_aus |>
  group_by(month) |>
  summarise(
    mean_latitude = mean(decimalLatitude, na.rm = TRUE),
    n_sightings = n())

# View monthly latitude summary
monthly_latitude

# Plot seasonal changes in whale sighting latitude ####
ggplot(monthly_latitude) +
  aes(x = month, y = mean_latitude) +
  geom_line(colour = "steelblue", linewidth = 1) +
  geom_point(size = 3, colour = "steelblue") +
  scale_x_continuous(breaks = 1:12) +
  labs(
    title = "Seasonal Changes in Humpback Whale Sighting Latitude",
    subtitle = "Eastern Australia",
    x = "Month",
    y = "Mean latitude (degrees)") +
  theme_minimal()

# Plot mean latitude during the main sighting season ####
monthly_latitude |>
  filter(month >= 5, month <= 11) |>
  ggplot(aes(x = month, y = mean_latitude)) +
  geom_line(colour = "steelblue", linewidth = 1) +
  geom_point(colour = "steelblue", size = 3) +
  scale_x_continuous(
    breaks = 5:11,
    labels = c("May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov")) +
  labs(
    title = "Seasonal Shift in Humpback Whale Sighting Latitude",
    subtitle = "Eastern Australia, May–November",
    x = "Month",
    y = "Mean latitude (°)") +
  theme_minimal()

# Load spatial analysis package
library(sf)

# Convert whale sightings to spatial points ####
whale_sf <- whale_east_aus |>
  st_as_sf(
    coords = c("decimalLongitude", "decimalLatitude"),
    crs = 4326,
    remove = FALSE)

# Check the spatial dataset
whale_sf

# Plot whale sightings using sf ####
ggplot() +
  geom_sf(
    data = whale_sf,
    colour = "steelblue",
    alpha = 0.2,
    size = 0.5) +
  labs(
    title = "Spatial Distribution of Humpback Whale Sightings",
    subtitle = "Eastern Australia",
    x = "Longitude",
    y = "Latitude") +
  theme_minimal()

# Load mapping package
library(rnaturalearth)

# Load Australian coastline ####
australia <- ne_countries(
  country = "Australia",
  scale = "medium",
  returnclass = "sf")

# Check the spatial data
australia

# Map humpback whale sightings by month ####

seasonal_map <- whale_sf |>
  filter(month >= 5, month <= 11) |>
  mutate(
    month_name = factor(
      month,
      levels = 5:11,
      labels = c("May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov"))) |>
  ggplot() +
  geom_sf(
    data = australia,
    fill = "grey90",
    colour = "grey40",
    linewidth = 0.3) +
  geom_sf(
    aes(colour = month_name),
    alpha = 0.75,
    size = 0.5,
    show.legend = FALSE) +
  facet_wrap(~month_name, ncol = 4) +
  coord_sf(
    xlim = c(145, 160),
    ylim = c(-45, -10),
    expand = FALSE) +
  scale_x_continuous(
    breaks = c(145, 150, 155, 160),
    labels = c("145°E", "150°E", "155°E", "160°E")) +
  scale_y_continuous(
    breaks = c(-45, -40, -35, -30, -25, -20, -15, -10),
    labels = c("45°S", "40°S", "35°S", "30°S",
               "25°S", "20°S", "15°S", "10°S")) +
  labs(
    title = "Seasonal Distribution of Humpback Whale Sightings",
    subtitle = "Eastern Australia, May–November",
    x = "Longitude",
    y = "Latitude") +
  theme_minimal() +
  theme(
    strip.text = element_text(size = 14, face = "bold"),
    axis.text.x = element_text(size = 9),
    axis.text.y = element_text(size = 10),
    axis.title = element_text(size = 14),
    plot.title = element_text(size = 20, face = "bold"),
    plot.subtitle = element_text(size = 14),
    panel.grid.major = element_line(colour = "grey85"),
    panel.spacing = unit(0.8, "lines"))

seasonal_map

# Save seasonal whale sighting map ####
ggsave(
  filename = here::here("output/whale_seasonal_map.png"),
  plot = seasonal_map,
  width = 12,
  height = 9,
  dpi = 300)

# Summarise monthly whale sighting latitude ####
latitude_summary <- whale_east_aus |>
  filter(month >= 5, month <= 11) |>
  group_by(month) |>
  summarise(
    n_sightings = n(),
    mean_latitude = mean(decimalLatitude),
    median_latitude = median(decimalLatitude),
    lower_quartile = quantile(decimalLatitude, 0.25),
    upper_quartile = quantile(decimalLatitude, 0.75))

# View the summary
latitude_summary

# Plot median latitude and interquartile range ####
ggplot(latitude_summary) +
  aes(x = month, y = median_latitude) +
  geom_ribbon(
    aes(
      ymin = lower_quartile,
      ymax = upper_quartile),
    fill = "steelblue",
    alpha = 0.2) +
  geom_line(colour = "steelblue", linewidth = 1) +
  geom_point(colour = "steelblue", size = 3) +
  scale_x_continuous(
    breaks = 5:11,
    labels = c("May", "Jun", "Jul", "Aug",
               "Sep", "Oct", "Nov")) +
  labs(
    title = "Seasonal Distribution of Humpback Whale Sightings",
    subtitle = "Median latitude and interquartile range",
    x = "Month",
    y = "Latitude (°)") +
  theme_minimal()

# Check whale sighting records by year ####
yearly_sightings <- whale_east_aus |>
  group_by(year) |>
  summarise(
    n_sightings = n()) |>
  arrange(year)

# View yearly sighting counts
yearly_sightings

# View all yearly sighting counts ####
print(yearly_sightings, n = Inf)

# Calculate monthly median latitude for each year ####
yearly_latitude <- whale_east_aus |>
  filter(month >= 5, month <= 11) |>
  group_by(year, month) |>
  summarise(
    n_sightings = n(),
    median_latitude = median(decimalLatitude),
    .groups = "drop")

# View the results
head(yearly_latitude)

# Compare seasonal sighting latitude across years ####
yearly_comparison_plot <- yearly_latitude |>
  filter(n_sightings >= 20) |>
  ggplot(aes(
    x = month,
    y = median_latitude,
    group = year)) +
  geom_line(
    colour = "steelblue",
    alpha = 0.3) +
  scale_x_continuous(
    breaks = 5:11,
    labels = c("May", "Jun", "Jul", "Aug",
               "Sep", "Oct", "Nov")) +
  labs(
    title = "Seasonal Whale Sighting Patterns Across Years",
    subtitle = "Median latitude by year, minimum 20 records per month",
    x = "Month",
    y = "Median latitude (°)") +
  theme_minimal()

# Save yearly comparison figure ####
ggsave(
  filename = here::here("output/whale_yearly_comparison.png"),
  plot = yearly_comparison_plot,
  width = 9,
  height = 6,
  dpi = 300)

