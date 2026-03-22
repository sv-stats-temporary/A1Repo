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

d=read.csv("data/FIFTR-Clean.csv")
skimr::skim(d)

# initial plots

ggplot(d,aes(treatment,AF,fill=treatment))+
  geom_boxplot()+
  scale_fill_viridis_d(begin = 0.2,end = 0.8)

ggplot(d,aes(treatment,PR,color=treatment))+
  geom_count()+
  scale_color_viridis_d(begin = 0.2,end = 0.8)+
  scale_size_area()

  


plot(d$age,d$AF) 
  # Interesting, presumably results from different treatments
ggplot(d,mapping = aes(age,AF,color=treatment))+
  geom_point()+
  scale_color_viridis_d(begin = 0.2,end = 0.8)

plot(d$age,d$PR) 

ggplot(d,mapping = aes(age,PR,color=treatment))+
  geom_point()+
  facet_grid(~treatment)+
  scale_color_viridis_d(begin = 0.2,end = 0.8)
  # hard to see here, above countplot is nicer

ggplot(d,aes(sex,AF,fill = treatment))+
  geom_boxplot()+
  scale_fill_viridis_d(begin = 0.2,end = 0.8)

ggplot(d,mapping = aes(sex,PR,color=treatment))+
  geom_count()+
  facet_wrap(~treatment)+
  scale_color_viridis_d(begin = 0.2,end = 0.8)

#drs=d|>
 # select(4:53)
#for (g in colnames(drs)) {
#g=colnames(drs)[1]
  #ggplot(d,aes(.data[[g]],AF,fill=treatment))+
    #geom_boxplot()+
    #scale_fill_viridis_d(begin = 0.2,end = 0.8)
  #readline();
#}
  # Did not work, will be rough checking every combination

drs=d|>
 select(4:53)

p_load(gt)
d |> group_by(treatment) |>
# group_by(al) |>
  reframe(mean(AF),fct_count(PR)) |>
  gt()

p_load(table1)

table1(~AF+PR| treatment*d[[4]] ,data = d)



ggplot(d,aes(PR,AF,fill=treatment))+
  geom_boxplot()

d|>
  group_by(treatment,sex)|>
  reframe("Mean AF"=mean(AF),"Prop. Positive" = fct_count(PR,prop = T)$p[2])|>
  gt() |>
  cols_label(treatment="Treatment",sex="Sex")




ggplot(d,mapping = aes(age,PR,color=treatment))+
  geom_jitter(width = 0.1,height = 0.1)+
  scale_color_viridis_d(begin = 0.2,end = 0.8)+
  labs(x="Age",y="Positive Response",color="Treatment")
# hard to see here, above countplot is nicer

ggplot(d,aes(treatment,PR,color=treatment))+
  geom_count()+
  scale_color_viridis_d(begin = 0.2,end = 0.8)+
  scale_size_area()

ggplot(d,mapping = aes(x=sex,alpha=PR,fill=treatment))+
  geom_bar(position = "fill")+
  guides(alpha=F)+
  facet_wrap(~treatment)+
  scale_fill_viridis_d(begin = 0.2,end = 0.8)+
  scale_y_continuous(labels = scales::percent)+
  labs(x="Sex",y="Proportion Positive",fill="Treatment",alpha=NA)
