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

## Load data -------------------------------------------------------------------

tour_data <- read.csv("data/raw/tour_data.csv") |>
  clean_names()

# PROCESSING ###################################################################
#Read your data into an object called tour_data <- and clean the column names
#Inspect your data. How many columns / rows? What are these columns?
#Create a new object called tour_data_clean <- and add a new column called date that contains the date. We will build a large pipeline starting here.
#Remove the year, month, and day columns that we no longer need
#Place the date column all the way to the left

dim(tour_data)
colnames(tour_data)


## Some step -------------------------------------------------------------------

# VISUALIZE ####################################################################
tour_data_clean

## Another step ----------------------------------------------------------------
#Data contained in a column with strings of text

tour_data_clean <-tour_data |>
  mutate(date = make_date(year, month, day)) |>
  select(date, everything(), -c(year, month, day)) |>
  separate_longer_delim(cols = notes,
                        delim = ";") |>
  mutate(notes = str_to_lower(notes),
         notes = str_remove(notes, "s$"))
# ANALYSIS #####################################################################

## Almost last step ------------------------------------------------------------
#Using the str_extract() function, build a new column called fauna that contains the species observed2
#Print your data to the console. Does fauna look right?
#Using the str_extract() function, build a new column called n that contains the number of organisms observed (make sure it’s numeric)
#Remove the notes column

tour_data_clean <-tour_data |>
  mutate(date = make_date(year, month, day)) |>
  select(date, everything(), -c(year, month, day)) |>
  separate_longer_delim(cols = notes,
                        delim = ";") |>
  mutate(notes = str_to_lower(notes),
         notes = str_remove(notes, "s$"),
         fauna = str_extract(notes, "[a-z ]+$"),
         fauna = str_squish(fauna),
         n = str_extract(notes, "[:digit:]+"),
         n = as.numeric(n)) |>
  select(-notes)


# EXPORT #######################################################################

## The final step --------------------------------------------------------------

#Build a data_viz version

tour_data_viz <- tour_data_clean |>
  group_by(vessel) |>
  mutate(trips = n_distinct(date)) |>
  group_by(vessel, fauna) |>
  summarize(n_per_trip = sum (n / trips),
            .groups = "drop")

ggplot(data = tour_data_viz,
       mapping = aes(x = fauna,
                     y = n_per_trip)) +
  geom_col() +
  facet_wrap(~vessel,
             ncol = 1) +
  labs(x = "Species",
       y = "Relative abundance") +
  theme_minimal()



