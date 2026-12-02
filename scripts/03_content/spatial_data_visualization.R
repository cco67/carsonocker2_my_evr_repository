################################################################################
################################################################################
# Carson Ocker
# cco67@miami.edu
# 09/10/2026
#
# Map Showing The Survey Areas For The 2025 Alaska Groundfish 
#by Gear Survey
#
################################################################################
# SET UP #######################################################################

## Load packages ---------------------------------------------------------------

#Loading all the necessary packages I need to generate a map showing the Gulf
#of Alaska, Bering Sea, and their respective coastlines
library(EVR628tools)
library(tidyterra)
library(tidyverse)
library(ggspatial)
library(rnaturalearth)
library(sf)
library(mapview)
library(terra)
library(maps)

## Load data -------------------------------------------------------------------
BerSea <-read_sf("data/raw/iho (2)/iho.shp") #Shapefile data showing the area of the ocean
#encompassing the Bering Sea
GoA <-read_sf("data/raw/eez_iho/eez_iho.shp") #Shapefile data showing the area of the ocean
#encompassing the Gulf of Alaska
coast <-ne_countries(country = c("United States of America", "Canada")) #Map data showing
#the relative location of the US and Canadian Coastlines


# PROCESSING ##################################################################

#Creating a ggplot to highlight the survey areas and show their relative positions
#along the Alaskan coast
AlaskaMap <-ggplot() +
  geom_sf(data = BerSea, fill = "gray", linewidth = 0.25, color = "black") +
  geom_sf(data = GoA, fill = "green", linewidth = 0.25, color = "black") +
  geom_sf(data = coast, fill = "blue") +
  geom_sf_text(data = GoA,   label = "Gulf of Alaska", size = 1) + #Labeling the Gulf of Alaska survey Area
  geom_sf_text(data = BerSea,   label = "Bering Sea", size = 1) + #Labeling the Bering Sea survey Area
  annotation_north_arrow(location = "tl") + #Creating a North Arrow to show the orientation of the map
  annotation_scale(location = "bl") + #Creating a scale bare to show the relative distances on the map 

  scale_x_continuous(expand = c(0, 0)) + #Trimming white space on the x axis
  scale_y_continuous(expand = c(0, 0)) + #Trimming white space on the y axis

#Adding Labels to the Map
  theme_bw() + 
   labs(fill = "Area Surveyed",
       x = "Longitude",
       y = "Latitude",
       title = "Areas Surveyed During NOAA Fisheries Catch and Landings Report 2025",
       subtitle = "Alaska Groundfish by Gear Survey in Bering Sea and Gulf of Alaska",
       caption = "Data sources: NOAA Fisheries, Marineregions.org")

AlaskaMap

#Saving a png image of the map in the image folder in my results folder in my repository
ggsave(plot = AlaskaMap,
       filename = "results/img/AlaskaMap.png")

