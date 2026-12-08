# [Comparing the 2025 Groundfish Catch Data by Gear in the Gulf of Alaska and Bering Sea]

This project utilizes publicly available data from NOAA and Marineregions.org to compare and contrast the diversity and total amount in lbs of groundfish caught using multiple gear types in two different survey areas. The groundfish catch data was collected in 2025, and the two survey areas were the Gulf of Alaska and the Bering Sea. This project uses R code to create a map that show where the two survey areas are located in relation to each other, and to build multiple bar graphs that visualize the varying groundfish catch data by gear type and survey area.

## Data sources

### `data/raw/iho (2)/iho.shp`

- **Title of the dataset:** Bering Sea
- **Source:** Marineregions.org https://www.marineregions.org/gazetteer.php?p=details&id=4310
- **Date of download or access, if relevant:** Nov 12, 2026

### `data/raw/eez_iho/eez_iho.shp`

- **Title of the dataset:** United States (Alaska) part of the Gulf of Alaska
- **Source:** Marineregions.org https://marineregions.org/gazetteer.php/gazetteer.php?p=details&id=25503
- **Date of download or access, if relevant:** Nov 12, 2026

### `data/raw/car220_gear2025.csv`

- **Title of the dataset:** 2025 Bering Sea Aleutian Islands and Gulf of Alaska Report by Gear Type
- **Source:** NOAA Fisheries | Fisheries Catch and Landings Reports in Alaska BSAI/GOA Groundfish Combined Groundfish by Gear 2025 https://www.fisheries.noaa.gov/alaska/commercial-fishing/fisheries-catch-and-landings-reports-alaska
- **Date of download or access, if relevant:** Oct 1, 2026

## Repository structure and contents

- `data`: Folder that contains the raw, processed, and output data folders
  - `data/raw/iho/iho.shp`: Raw map data for the Bering Sea
  - `data/raw/iho (1)/iho.shp`: Raw map data for the Gulf of Alaska
  - `data/raw/iho/car220_gear2025.cv`: Raw groundfish catch data by gear type in the Bering Sea and Gulf of Alaska in 2025
  - `data/processed/groundfish_processed_data.rds`: Rds file that shows the processed groundfish catch data by gear type in the Bering Sea and Gulf of Alaska in 2025
- `scripts`: Folder that contains every R script used to create the map and bar graphs
  - `scripts/01_processing/data_processing.R`: This file reads `data/raw/car220_gear2025.csv`, adds a column that converts the catch of groundfish from metric tons to lbs, and exports `data/processed/groundfish_processed_data.rds`
  - `scripts/03_content/exploratory_data_visualization.R`: This file reads `data/processed/groundfish_processed_data.rds`, builds multiple bar plots, and exports the bar plots to `results/img/groundfish_data_gear.png`, `results/img/groundfish_data_totalcatch.png`, and `results/img/groundfish_data_area.png`
  - `scripts/03_content/spatial_data_visualization.R`: This file reads `data/raw/iho/iho.shp` and `data/raw/iho (1)/iho.shp`, builds a map, and exports the map as `results/img/AlaskaMap.png`
- `results`: Folder that contains the outputs of all the R scripts
  - `results/img/AlaskaMap.png` Map of the two groundfish survey areas, produced by `scripts/03_content/spatial_data_visualization.R`
  - `results/img/groundfish_data_area.png` Set of bar plots comparing the catch in ibs of every species of groundfish caught in the Gulf of Alaska with the catch in ibs of every species of groundfish caught in the Bering Sea, produced by `scripts/03_content/exploratory_data_visualization.R`
  - `results/img/groundfish_data_gear.png` Set of bar plots comparing catch in ibs of every species of groundfish caught with each of the 5 gear types, produced by `scripts/03_content/exploratory_data_visualization.R`
  - `results/img/groundfish_data_totalcatch.png` Bar plot comparing the total catch in ibs of every species of groundfish, produced by `scripts/03_content/exploratory_data_visualization.R`
- `.gitignore`: Contains a list of files that are currently not being tracked by Git to stay untracked
- `.carsonocker2_my_evr_repository.Rproj`: Shortcut to add R scripts to the repository
- `final_project.html`: Html file of my final project
- `final_project.qmd`: Quarto markdown file showing the code and text used to generate the html file of the final project
- `https://github.com/cco67/carsonocker2_my_evr_repository/blob/f980db1f3d854002df110d52032d26f40ddbe23c/final_project.html`: Link to rendered html file of final project
