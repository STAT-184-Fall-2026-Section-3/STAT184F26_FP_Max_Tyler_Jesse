library(dplyr)
library(kableExtra)
library(tidyr)
library(tidyverse)
library(knitr)
library(ggplot2)

qb_individual <- read.csv("MVP_QB_individual.csv") %>%
  select(!c(Age, Lg, G, X1D, Succ., Lng, Y.A, AY.A, Yds.1, Sk., ANY.A, RushSucc., RushLng)) %>%
  rename(
    year = Year,
    team = Team,
    position = Pos,
    games_started = GS,
    record = QBrec,
    num_completions = Cmp,
    num_attempts = Att,
    completion_pct = Cmp.,
    pass_yds = Yds,
    pass_td = TD,
    td_pct = TD.,
    interceptions = Int,
    interception_pct = Int.,
    yds_per_completion = Y.C,
    yds_per_game = Y.G,
    
    
  )
  
rb_individual <- read.csv("MVP_RB_individual.csv", header = TRUE, skip = 1)
team_rankings <- read.csv("Team Rankings.xlsx - sportsref_download.csv")
