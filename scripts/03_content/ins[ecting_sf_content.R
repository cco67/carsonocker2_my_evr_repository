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
library(sf)
library(tidyverse)
## Load data -------------------------------------------------------------------
data("data_milton_sf") # Load
class(data_milton_sf) # Inspect it
# PROCESSING ###################################################################
plot(data_milton_sf)
## Some step -------------------------------------------------------------------

data_milton_sf$wind_speed |> mean()

##Keep only some columns

milton_light <- data_milton_sf |>
  select(iso_time, wind_speed)

milton_light

# VISUALIZE ####################################################################

#Trying ggplot
ggplot(data = milton_light) +
  geom_sf(mapping = aes(color = wind_speed))

## ggplot for the non spacial data
ggplot(data = milton_light,
       mapping = aes(x = iso_time,
                     y = wind_speed)) +
  geom_line()

## Another step ----------------------------------------------------------------
## A Map of the US

USA <- rnaturalearth::ne_states(geounit = "United States") |>
                                 filter(!name %in% c("Hawaii", "Alaska"))

USA <- rnaturalearth::ne_states(geounit = "United States of America") |> 
  filter(!name %in% c("Hawaii", "Alaska"))

plot(USA, max.plot = 1)

plot(USA["name"])
plot(USA[,18])

#Adding layers
plot(USA[,1], reset = F)
plot(FL, add = T, col = "orange")
plot(data_milton_sf, add = T, col = "red")
plot(MEX, add = T, col = "gray")

#Visualizing sf objects with ggplot
p <- ggplot(data = USA) +
  geom_sf(fill = "gray90")

p

p +
  geom_sf(data = FL, fill = "orange") +
  geom_sf(data = data_milton_sf,
          mapping = aes(color = wind_speed), size = 1) +
  geom_sf(data = MEX)

#
# ANALYSIS #####################################################################

## Almost last step ------------------------------------------------------------

# EXPORT #######################################################################

## The final step --------------------------------------------------------------
