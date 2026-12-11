# RQ 3 Script 
# RQ 3: Assess how representative the sample is compared to the
# population.

## Loading the libraries

library(here)
library(ggplot2)

RegionA <- read.csv(here("RegionAClean.csv"))
RegionB <- read.csv(here("RegionBClean.csv"))
RegionP <- read.csv(here("RegionPClean.csv"))
RegionZ <- read.csv(here("RegionZClean.csv"))
SouthEastern <- read.csv(here("SouthEastRegionClean.csv"))

POP <- readRDS(here("POP.rds"))

# Brief viewing the data 
View(POP)
str(RegionA)


# The population as the Southeastern Region data. 
# Comparing the sample data from different regions A, B, P and Z to the SouthEast Region data. 
# the rds file POP should be used as it described the count of subgroups in different regions, gender, and age bands. 
# However, I didn't come up with the idea how to use POP to compare without knowing the specific age bands and what do they mean. 
# This could be conducted in further analysis. 

# First use region Z as the example to compare with SouthEastern.
# First compare the age distribution within two groups. 
# With two sample unpaired t-test. 
hist(RegionZ$Age)
hist(SouthEastern$Age)
mean(SouthEastern$Age, na.rm = TRUE)
mean(RegionZ$Age, na.rm = TRUE)
# The SouthEatern population is right skewed with most of people in their 30s and 40s. 
# The Region Z has most people in age 40, but there are some more people in their 80s. 
# remove the nas first
SouthEastern[!is.na(Age)] # Got errors for this line, unable to remove the NAs.

age_t.test_regionZ <- t.test(RegionZ$Age ~ SouthEastern$Age)

