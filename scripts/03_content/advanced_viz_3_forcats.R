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
library(EVR628tools)
library(tidyverse)

#Load data
data("data_geartypes")
data_geartypes
view(data_geartypes)

#Task: Number of vessels by gear type

data("data_geartypes")
data_geartypes
view(data_geartypes)
gear_summary <- data_geartypes |>
  group_by(geartype) |>
  summarize(n_vessels = n_distinct(vessel_id)) |> 
  arrange(desc(n_vessels))

gear_summary

# Default order (alphabetical)
ggplot(gear_summary, aes(x = n_vessels, y = geartype)) +
  geom_col()

?fct_reorder

#Reorder baded on n_vessel

gear_summary <- data_geartypes |>
  group_by(geartype) |>
  summarize(n_vessels = n_distinct(vessel_id)) |> 
  mutate(geartype = fct_reorder(.f = geartype, .x = n_vessels))
gear_summary

ggplot(gear_summary, aes(x = n_vessels, y = geartype)) +
  geom_col()

#lumping smaller categories -> less common gear types (others)

gear_summary <- data_geartypes |>
  mutate(geartype = fct_lump_n(f = geartype, n = 3)) |>     # Keep top 3, lump the rest)
  group_by(geartype) |>
  summarize(n_vessels = n_distinct(vessel_id)) |> 
  arrange(desc(n_vessels)) |>  
  mutate(geartype = fct_reorder(.f = geartype, .x = n_vessels)) # Then reorder based on new n by groups
gear_summary

ggplot(gear_summary, aes(x = n_vessels, y = geartype)) +
  geom_col()


#Reordering factor levels by hand -> Total Activity by gear type
gear_summary <- data_geartypes |>
  mutate(geartype = fct_lump_n(f = geartype, n = 3)) |>     # Keep top 3, lump the rest)
  group_by(geartype) |>
  summarize(n_vessels = n_distinct(vessel_id)) |> 
  arrange(desc(n_vessels)) |>  
  mutate(geartype = fct_reorder(.f = geartype, .x = n_vessels), # Then reorder based on new n by groups
         geartype = fct_relevel(.f = geartype, c("FISHING", "POLE_AND_LINE", "TRAWLERS", "Other")))
gear_summary

ggplot(gear_summary, aes(x = n_vessels, y = geartype)) +
  geom_col()

#Recoding factor levels -> gears that touch the bottom vs those that don't

gear_summary <- data_geartypes |> 
  mutate(geartype = fct_collapse(geartype,
                                 "BOTTOM" = c("DREDGE_FISHING", "SET_GILLNETS",
                                              "SET_LONGLINES", "TRAWLERS"),
                                 "SURFACE" = c("DRIFTING_LONGLINES", "OTHER_PURSE_SEINES",
                                               "POLE_AND_LINE", "PURSE_SEINES",
                                               "TROLLERS", "TUNA_PURSE_SEINES"))) |>
  group_by(geartype) |>
  summarize(n_vessels = n_distinct(vessel_id))

gear_summary # Unspecified factor levels are left unmodified

ggplot(gear_summary, aes(x = n_vessels, y = geartype)) +
  geom_col()


