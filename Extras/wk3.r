## R Code by SAREL VENTER
## sarel.venter@adelaide.eu.au

# Usefull packages to load always 
# defined in ~/.config/rstudio/templates
library(pacman)
p_load(tidyverse, viridis, viridisLite, ggplot2, patchwork, rstan)
options(mc.cores = parallel::detectCores())
rstan_options(auto_write = TRUE)


## NEW CODE STARTS HERE
p_load(pixarfilms)
films = pixar_films
people = pixar_people
genres = pixarfilms::genres
money = box_office
rating = public_response
awards = academy


#genres, awards and people will be problem
data = films |>
  left_join(money, by="film")|>
  left_join(rating,by = "film")

genres = genres |>
  dummy_cols(select_columns = "genre")|>
  group_by(film)|>
  select(!genre)## UNFINISHED CLEANING
  summarise(film, rowSums())

