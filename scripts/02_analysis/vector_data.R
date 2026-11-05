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
library(tidyverse)
library(janitor)
library(sf)
library(EVR628tools)
library(mapview)
library(rnaturalearth)
mapviewOptions(basemaps = "Esri.WorldGrayCanvas")

## Load data -------------------------------------------------------------------
FL_counties <- read_sf("data/raw/Florida_County_Boundaries_with_FDOT_Districts_-801746881308969010.gpkg")|>
  clean_names() |>
  st_set_geometry("geometry")
view(FL_counties)
dim(FL_counties)
colnames(FL_counties)


plot(FL_counties, max.plot = 1)

mapview(FL_counties)

mapviewOptions(basemaps = "Esri.WorldGrayCanvas")

# Load FL counties
FL_counties <- read_sf("data/raw/Florida_County_Boundaries_with_FDOT_Districts_-801746881308969010.gpkg") |> 
  clean_names() |> 
  st_set_geometry("geometry")
# PROCESSING ###################################################################

## Some step -------------------------------------------------------------------
FL_counties <- read_sf("data/raw/Florida_County_Boundaries_with_FDOT_Districts_-801746881308969010.gpkg") |> 
  clean_names() |> 
  st_set_geometry("geometry") |> 
  select(county_name = name,
         county_fips = first_fips)
FL_counties

# VISUALIZE ####################################################################
data("data_hurricanes")

dim(data_hurricanes)
class(data_hurricanes)
colnames(data_hurricanes)
plot(data_hurricanes, max.plot = 1)
mapview(data_hurricanes)
## Another step ----------------------------------------------------------------

# ANALYSIS #####################################################################


county_hur <-st_join(FL_counties, data_hurricanes) |>
  group_by(county_name) |>
  summarize(number_hur = n_distinct(name,
                                    na.rm = T), 
            groups = "drop")
view(county_hur)

#Lets make a map, where the fill of each county is given by the number of storms

ggplot(data = county_hur, 
       mapping = aes(fill = number_hur)) +
  geom_sf() +
  labs(fill = "# Storms") +
  theme_bw()

FL_hurricanes <-st_filter(data_hurricanes, FL_counties) |>
  st_crop(FL_counties)
FL_hurricanes


ggplot() +
  geom_sf(data = county_hur,
          mapping = aes(fill = number_hur),
          color = "black") + 
  geom_sf(data = FL_hurricanes,
          mapping = aes(color = name)) +
  scale_fill_viridis_c() +
  scale_color_manual(values = palette_UM(n = 7)) +
  theme_bw() +
  labs(title = "Storm exposure by county",
       subtitle = "Named storms between 2022 and 2024",
       x = "Lon",
       y = "Lat",
       color = "Storm name",
       fill = "# Storms")


## Almost last step ------------------------------------------------------------
#Exercise 3 Building your own sf object

data("data_milton")

head(data_milton, 10)

milton_sf <-st_as_sf(x = data_milton,
                     coords = c("lat", "lon"),
                     crs = 4326)

mapview(milton_sf)

#Plot is using base plot() or ggplot()
ggplot() +
  geom_sf(data = FL_counties) +
  geom_sf(data = milton_sf)
# EXPORT #######################################################################

## The final step --------------------------------------------------------------


