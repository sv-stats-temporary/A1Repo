## R Code by SAREL VENTER
## sarel.venter@adelaide.eu.au

# Usefull packages to load always 
# defined in ~/.config/rstudio/templates
library(pacman)
p_load(tidyverse, viridis, viridisLite, ggplot2, patchwork, rstan)
options(mc.cores = parallel::detectCores())
rstan_options(auto_write = TRUE)


## NEW CODE STARTS HERE
# Exploratory Data Analysis