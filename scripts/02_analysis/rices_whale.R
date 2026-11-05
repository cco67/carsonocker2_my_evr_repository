################################################################################
# testheader
################################################################################
#
# Carson Ocker
# cco67@miami.edu
# 09/10/2026
#
# Description
#
################################################################################
# SET UP #######################################################################

## Load packages ---------------------------------------------------------------
library(EVR628tools)
library(tidyterra)
library(tidyverse)
library(ggspatial)
library(rnaturalearth)
library(sf)
library(mapview)
library(terra)
## Load data -------------------------------------------------------------------
whale <-read_sf("data/raw/shapefile_Rices_whale_core_distribution_area_Jun19_SERO.shp")
depth <-rast("data/raw/depth_raster.tif")
coast <- ne_countries(country = c("United States of America",
                                  "Mexico",
                                  "Belize",
                                  "Guatemala"))
# PROCESSING ###################################################################
data("data_fishing_effort")

mapview(list(whale, coast))

data_fishing_effort
## Some step -------------------------------------------------------------------
effort_raster <- data_fishing_effort |>    # Start with my data.frame
  group_by(lon, lat) |>                    # group by lon and lat
  summarize(hours = sum(effort_hours,
                        na.rm = T),
            .groups = "drop") |>  # Calculate total effort by pixel
  rast(crs = "EPSG:4326")                  # Build a raster

# Print raster to console
effort_raster
# VISUALIZE ####################################################################
plot(effort_raster)
## Another step ----------------------------------------------------------------
# extract(effort_raster, whale)                      # Simple extraction (I'm not running it here to save space)
extract(effort_raster, whale, xy = T, exact = T) |>
  as_tibble()

extract(effort_raster, whale, fun = "sum", na.rm = T) #calculate sum

extract(effort_raster, whale, fun = "sum", na.rm = T, touches = T) 

extract(effort_raster, whale, fun = "sum", na.rm = T, exact = T) #fishing hours inside core habitat

#Visualize

#What is the extent of the depth raster? 
#How about the extent dor the coast vector? Clearly we will need to modify their extents.

#Use crop() to crop the depth raster so that it matches the extent of the effort_raster7. 
#Save the new depth raster to gulf_depth.

gulf_depth<- crop(depth, effort_raster)
plot(gulf_depth)

#The coast vector data contains the entire boundaries for the four countries. Let’s also crop it to match effort_raster, but this time using st_crop(). Save the new vector file to gulf_coast.
# ANALYSIS #####################################################################
gulf_coast <- st_crop(coast, effort_raster)
plot(gulf_coast, max.plot = 1)

ggplot() +
  # Add the depth contours as the first laeyer
  geom_spatraster_contour(data = gulf_depth,
                          aes(colour = after_stat(level)),
                          linewidth = 0.5) +
  geom_spatraster(data = log(effort_raster)) +
  geom_sf(data = gulf_coast, fill = "gray") +
  geom_sf(data = whale, fill = "transparent", linewidth = 2, color = "black") +
  scale_color_viridis_c(option = "mako") +
  scale_fill_viridis_c(option = "magma",
                       na.value = "transparent") +
  # Add a north arrow from ggspatial
  annotation_north_arrow(location = "tl") +
  # Add a scalebar from ggspatial
  annotation_scale(location = "bl") +
  # Trim whitespace
  scale_x_continuous(expand = c(0, 0)) +
  scale_y_continuous(expand = c(0, 0)) +
  # Update labels
  theme_bw() +
   labs(color = "Depth (m)",
       fill = "Effort [log(hours)]",
       x = "Longitude",
       y = "Latitude",
       title = "Fishing effort in and around Rice's whale core habitat",
       subtitle = "2664.6 hours inside core habitat detected during 2024",
       caption = "Data sources: NOAA Fisheries, GMED, GFW")


## Almost last step ------------------------------------------------------------

# EXPORT #######################################################################

## The final step --------------------------------------------------------------
