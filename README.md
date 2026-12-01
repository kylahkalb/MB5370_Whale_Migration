# On the Move: Tracking Seasonal Humpback Whale Sightings Along Eastern Australia

## Project Overview

This project investigates seasonal patterns in humpback whale (*Megaptera novaeangliae*) sightings along eastern Australia using publicly available occurrence records from Happywhale, accessed through OBIS-SEAMAP.

Humpback whales migrate between Antarctic feeding grounds and warmer breeding areas along the Australian coast. Understanding when and where sightings occur can help us explore seasonal migration patterns and provide a foundation for future ecological monitoring.

The analysis was completed as part of MB5370 – Techniques in Marine Science at James Cook University.

## Research Question

**How does the spatial distribution of humpback whale sightings along eastern Australia vary throughout the year?**

## Dataset

The original Happywhale dataset contained 37,900 humpback whale occurrence records from the South Pacific, spanning 1989–2026.

I filtered the dataset to focus on eastern Australia using the following geographic boundaries:

- Latitude: 45°S to 10°S
- Longitude: 145°E to 160°E

This resulted in **29,330 sighting records** for analysis.

The geographic boundaries represent an exploratory study area rather than a formally defined migration corridor.

**Data source:** Happywhale (2026), accessed through OBIS-SEAMAP.

## Methods

The analysis was conducted in RStudio using packages including `tidyverse`, `ggplot2`, `sf`, `rnaturalearth`, and `here`.

### 1. Data Import and Preparation

I imported the occurrence data using `read_tsv()` and inspected its structure and missing values before filtering the records to the eastern Australian study area.

### 2. Seasonal Sighting Patterns

I grouped observations by month and calculated the total number of sighting records to examine seasonal variation in reporting.

### 3. Seasonal Latitude Changes

To investigate how sighting locations changed throughout the year, I calculated monthly median latitude and the interquartile range.

The median was used as a measure of central location because it is less influenced by extreme observations, while the interquartile range describes the spread of the middle 50% of sighting latitudes.

### 4. Spatial Mapping

I converted the occurrence records into spatial features using the `sf` package and mapped their locations along Australia's eastern coastline.

Monthly maps were created for May–November to visualise changes in the geographic distribution of observations.

### 5. Variation Across Years

I also calculated monthly median latitudes separately for individual years to investigate whether similar seasonal patterns were visible across the dataset.

Year–month combinations with fewer than 20 observations were excluded from this exploratory comparison.

## Key Findings

The analysis identified clear seasonal variation in reported humpback whale sightings along eastern Australia.

- Sighting records increased from June and peaked in August and September, with 8,571 and 8,845 records respectively.
- Median sighting latitude shifted northward from approximately 33.5°S in May to 25.1°S in August.
- Median latitude remained around 25°S in September before shifting southward again during October and November.
- Monthly spatial maps showed a similar pattern, with observations extending farther north during the middle of the season.
- Several individual years showed broadly similar seasonal changes, although the number of available records varied considerably.

These patterns are broadly consistent with the established seasonal migration of eastern Australian humpback whales.

## Limitations

The dataset contains reported observations rather than direct tracking data, so the results cannot describe the movements of individual whales.

Observation effort is also likely to vary between months, years and locations, meaning that differences in sighting counts do not necessarily reflect changes in whale abundance.

Additionally, the geographic study area was defined using a rectangular coordinate filter rather than a biologically validated migration corridor.

The analysis did not test the influence of climate change on migration patterns.

## Project Files

- `code/Whale_Migration.R` – Main R analysis script.
- `Whale_Migration_Analysis.Rmd` – Reproducible analysis report.
- `output/` – Generated figures and maps.
- `docs/` – Supporting project documents and rendered reports, where available.

The original occurrence dataset is available through the data source cited below.

## References

Andrews-Goff, V., et al. (2023). Australia's east coast humpback whales: Satellite tag-derived movements on breeding grounds, feeding grounds and along the northern and southern migration. *Biodiversity Data Journal, 11*, e114729. https://doi.org/10.3897/BDJ.11.e114729

Department of the Environment and Water Resources. (2007). *The humpback whales of eastern Australia*. Australian Government.

Dunlop, R., et al. (2025). Southern Ocean humpback whales are shifting to an earlier return migration. *Scientific Reports, 15*, Article 22859. https://doi.org/10.1038/s41598-025-07010-9

Happywhale. (2026). *Happywhale – Humpback whale in South Pacific Ocean* (Version 1.10.0) [Data set]. OBIS-SEAMAP. https://doi.org/10.82144/4135f1a5

## Acknowledgements

This project was completed for MB5370 at James Cook University. AI assistance was used to support debugging.
