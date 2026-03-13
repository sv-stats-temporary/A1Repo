## R Code by SAREL VENTER
## sarel.venter@adelaide.eu.au

# Usefull packages to load always 
# defined in ~/.config/rstudio/templates
library(pacman)
p_load(tidyverse, viridis, viridisLite, ggplot2, patchwork, rstan)
options(mc.cores = parallel::detectCores())
rstan_options(auto_write = TRUE)


## NEW CODE STARTS HERE
# Data Reading

p_load(readxl)
FIFTR = read_excel("raw-data/10-3-26-FITFR-final-data-v3.xlsx", 
                   skip = 1) # since we have a layer of meta-titles
view(FIFTR)

# Cleaning


