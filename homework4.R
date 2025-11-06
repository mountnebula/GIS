# week4 homework: compare the difference of gii2010 and gii2019

# prepare
library(janitor)
library(tidyverse)
library(sf)
install.packages("countrycode")
library(countrycode)

# read data
countries <- st_read("F:/CASA0005GIS/week4/World_Countries_(Generalized)_-573431906301700955/World_Countries_Generalized.shp")
hdr25 <- read_csv("F:/CASA0005GIS/week4/HDR25_Composite_indices_complete_time_series.csv",
                  locale=locale(encoding="latin1"),
                  na=" ")

help("countrycode")

# deal with the csv
gii <- hdr25 %>%
  clean_names() %>%
  select(iso3, country, gii_2010, gii_2019)%>%
  mutate(gii_diff = gii_2019 - gii_2010)%>%
  mutate(iso2code = countrycode(iso3, origin="iso3c", destination = "iso2c"))

# join datas
country_gii <- countries %>%
  clean_names()%>%
  left_join(., gii,
            by=c("iso"="iso2code"))
