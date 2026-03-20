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

skimr::skim(FIFTR)
FIFTR = as_tibble(FIFTR) |> 
  filter(!is.na(ID)) # removed a few empty rows 

FIFTR = FIFTR |>
  select(!smoker) |> # apparently this is supposed to only have one level
  select(!ID) # redundant, use row nums

  # correcting column types 

FIFTR$age=as.numeric(FIFTR$age)
FIFTR$age=ifelse(FIFTR$age==-99,NA,FIFTR$age)
  
  
  # dealing with factors
  FIFTR$sex = ifelse(str_detect(FIFTR$sex,"em"),"Female","Male")|>
    as.factor()

  # Factoring Genetics Data
FIFTR[grep("rs",colnames(FIFTR))] = lapply(FIFTR[grep("rs",colnames(FIFTR))], factor)

  # Dealing with treatment
FIFTR$treatment = str_to_upper(FIFTR$treatment) |> # assuming lowercase is wrong (check with karl)
  as.factor()

FIFTR$PR = as.factor(FIFTR$PR) # Dealing with PR


  # remove 1 level factor
  FIFTR = FIFTR |>
    select(!rs123456)
d = FIFTR # clean data
write.csv(d,file="data/FIFTR-Clean.csv")

