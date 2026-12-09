library(dplyr)
library(kableExtra)
library(tidyr)
library(tidyverse)
library(knitr)
library(ggplot2)

qb_individual <- read.csv("MVP_QB_individual.csv") %>%
  select(!c(Age, Lg, G, X1D, Succ., Lng, Y.A, AY.A, Yds.1,QBR, Sk., ANY.A, RushSucc., RushLng))%>%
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
    passer_rating = Rate,
    sacks_taken = Sk,
    net_yds_per_attempt = NY.A,
    fourth_quarter_comebacks = X4QC,
    game_winning_drives = GWD,
    approx_value = AV,
    num_carries = RushAtt,
    rushing_yds = RushYds,
    rushing_td = RushTD,
    rushing_first_downs = Rush1D,
    yds_per_carry = RushY.A,
    rushing_yds_per_game = RushY.G,
    carries_per_game = RushA.G
  )
  
rb_individual <- read.csv("MVP_RB_individual.csv", header = TRUE, skip = 1) %>%
  select(!c(Age, Lg, G, Succ., Lng, Tgt, Succ..1, Lng.1, Y.Tgt, RRTD))
team_rankings <- read.csv("Team Rankings.xlsx - sportsref_download.csv")
