

temporary readme
Used .Rprofile

library(pacman)
p_load(tidyverse,tidymodels,fs,here,ggplot2,txtplot,plotcli,loo,skimr,quarto,plotly,patchwork,RSQLite,gt,leaflet,viridis,viridisLite,BiocManager,dplyr)
p_load(rstan)
options(mc.cores = parallel::detectCores())
rstan_options(auto_write = TRUE)

