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
library(EVR628tools)
## Load data -------------------------------------------------------------------
data("data_lionfish")
#Using the data_lionfish data, build a histogram of lionfish length 
#(total_length_m) for all fish sampled from site == Paraiso. 
#Don’t worry about themes and labels for now.

# PROCESSING ###################################################################
data_paraiso <-data_lionfish |>
  filter(site == "Paraiso")

## Some step -------------------------------------------------------------------

# VISUALIZE ####################################################################

## Another step ----------------------------------------------------------------
plot_paraiso <- ggplot(data = data_paraiso,
       mapping = aes(x = total_length_mm)) +
  geom_histogram(binwidth = 50)


# ANALYSIS #####################################################################

## Almost last step ------------------------------------------------------------

# EXPORT #######################################################################
ggsave(plot = plot_paraiso,
       filename = "results/img/paraiso.png",
       width = 6,
       height = 4)
## The final step --------------------------------------------------------------
