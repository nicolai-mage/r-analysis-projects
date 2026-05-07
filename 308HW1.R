install.packages('tidyverse')
install.packages('readxl')
library(tidyverse)

#Question1
library(readxl)
read_excel('CarDepreciation.xlsx')
car <- read_excel('CarDepreciation.xlsx')
head(car)
subset_car <- car[,c("Car", "Depreciation")]

#Question2
cols <- c("Name", "Company", "Serving", "Calories", "Fat", "Sodium", 
          "Carbs","Fiber", "Sugars", "Protein")
Cereal <- read_csv("https://www4.stat.ncsu.edu/~online/datasets/Cereal.csv", 
                   col_names = FALSE)
colnames(Cereal) <- cols
print(names(Cereal))
head(Cereal)
print(Cereal)
print(Cereal, n = Inf)

#FindingData
library(readr)
read_csv("all_seasons.csv")
library(dplyr)
df <- read_csv("all_seasons.csv")
top_nba_players <- df %>%
  select(player_name, team_abbreviation, gp, pts, net_rating) %>%
  arrange(desc(pts)) %>%
  slice_head(n = 20)
print(top_nba_players)
glimpse(df)
glimpse(top_nba_players)
