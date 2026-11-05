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
library(terra)
library(tidyterra)
## Load data -------------------------------------------------------------------
depth <- rast("data/raw/depth_raster.tif")

ext(depth)   # Gets the extent
res(depth)   # Gets the resolution
dim(depth)   # Returns nrow, ncol, nlayers
ncell(depth) # Number of pixels (values)
# PROCESSING ###################################################################

## Some step -------------------------------------------------------------------

# VISUALIZE ####################################################################

plot(depth)
plot(land, add = T)
## Another step ----------------------------------------------------------------
##Read multiple rasters and build a stack


# Let's read habitat suitability models for four sea turtle species
log <- rast("data/raw/AquaMaps/Caretta_caretta.tiff")
green <- rast("data/raw/AquaMaps/Chelonia_mydas.tiff")
leather <- rast("data/raw/AquaMaps/Dermochelys_coriacea.tiff")
hawk <- rast("data/raw/AquaMaps/Eretmochelys_imbricata.tiff")
# We can combine them together using the `c()` function
turtles <- c(log, green, leather, hawk)
turtles

plot(turtles)

turtle_habitat <- turtles |> # Start from turtles
  # And pipe into filter()
  filter(Caretta_caretta > 0.5,
         Chelonia_mydas > 0.5,
         Dermochelys_coriacea > 0.5,
         Eretmochelys_imbricata > 0.5)
# Inspect the metadata
turtle_habitat
# And plot it
plot(turtle_habitat)
# ANALYSIS #####################################################################

## Almost last step ------------------------------------------------------------

# EXPORT #######################################################################

## The final step --------------------------------------------------------------
