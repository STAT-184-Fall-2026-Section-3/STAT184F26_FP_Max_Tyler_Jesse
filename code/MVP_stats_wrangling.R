library(dplyr)
library(kableExtra)
library(tidyr)
library(tidyverse)
library(knitr)
library(ggplot2)

qb_individual <- read.csv("data/MVP_QB_individual.csv") %>%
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
    carries_per_game = RushA.G,
    fumbles = Fmb
  ) %>%
  mutate(
    pass_yds_points = pass_yds * 0.04,
    pass_td_points = pass_td * 4,
    rushing_yds_points = rushing_yds * 0.1,
    rushing_td_points = rushing_td * 6,
    int_points = interceptions * -2,
    fumble_points = fumbles * -1,
    sack_points = sacks_taken * -0.5,
    scrimmage_yds = pass_yds + rushing_yds,
    
    total_points = pass_yds_points + pass_td_points + rushing_yds_points +
      rushing_td_points + int_points + sack_points + fumble_points
  ) %>%
  select(!c(pass_yds_points, pass_td_points, rushing_yds_points, rushing_td_points, int_points, sack_points, fumble_points))
  
  
rb_individual <- read.csv("data/MVP_RB_individual.csv", header = TRUE, skip = 1) %>%
  select(!c(Age, Lg, G, Succ., Lng, Tgt, Succ..1, Lng.1, Y.Tgt, RRTD)) %>%
  rename(
    year = Season,
    team = Team,
    position = Pos,
    games_started = GS,
    carries = Att,
    rushing_yds = Yds,
    rushing_td = TD,
    rushing_first_downs = X1D,
    yds_per_carry = Y.A,
    rushings_yds_per_game = Y.G,
    carries_per_game = A.G,
    receptions = Rec,
    receiving_yds = Yds.1,
    yds_per_reception = Y.R,
    receiving_td = TD.1,
    receiving_first_downs = X1D.1,
    receptions_per_game = R.G,
    catch_percentage = Ctch.,
    touches = Touch,
    yds_per_touch = Y.Tch,
    scrimmage_yds = YScm,
    fumbles = Fmb,
    approx_value = AV
  ) %>%
  mutate(
    scrimmage_yds_points = scrimmage_yds * 0.1,
    td_points = (receiving_td + rushing_td) * 6,
    reception_points = receptions * 1,
    fumble_points = fumbles * -1,
    
    total_points = scrimmage_yds_points + td_points + reception_points + fumble_points
  ) %>%
  select(!c(scrimmage_yds_points, td_points, reception_points, fumble_points))
  
team_rankings <- read.csv("data/team_rankings.csv") %>%
  rename(
    year = Year,
    position = Pos,
    name = Player,
    team = Team,
    offense_points_rank = Offense.Rank..points.,
    team_passing_td = Passing.TD,
    team_passing_yds = Passing.Yards,
    team_rushing_td = Rushing.TD,
    team_rushing_yds = Rushing.Yards,
    points_against = Points.Against,
    defense_ppg_allowed = Def.PPG,
    defense_points_rank = Defense.Rank..points.,
    games = Total.Games,
    wins = Wins,
    season_outcome = Playoff.Result..Round.reached.
  ) %>%
  mutate(
    scrimmage_yds = team_passing_yds + team_rushing_yds,
    # change team names to abbrevations to join data frames
    team = case_when(
      team == "Los Angeles Rams" ~ "LAR",
      team == "Buffalo Bills" ~ "BUF",
      team == "Baltimore Ravens" ~ "BAL",
      team == "Kansas City Chiefs" ~ "KAN",
      team == "Green Bay Packers" ~ "GNB",
      team == "New England Patriots" ~ "NWE",
      team == "Atlanta Falcons" ~ "ATL",
      team == "Carolina Panthers" ~ "CAR",
      team == "Denver Broncos" ~ "DEN",
      team == "Minnesota Vikings" ~ "MIN",
      team == "Indianapolis Colts" ~ "IND",
      team == "San Diego Chargers" ~ "SDG",
      team == "Seattle Seahawks" ~ "SEA",
      team == "Tennessee Titans" ~ "TEN",
      team == "Oakland Raiders" ~ "OAK",
      team == "St. Louis Rams" ~ "STL"
    )
  )

# combine all 3 data frames
individual_stats <- bind_rows(qb_individual, rb_individual)
full_stats <- full_join(individual_stats, team_rankings, by = join_by(year, team, position)) %>%
  rename(
    "scrimmage_yds" = scrimmage_yds.x,
    "team_scrimmage_yds" = scrimmage_yds.y
  ) %>%
  mutate(
    pass_td = replace_na(pass_td, 0),
    receiving_td = replace_na(receiving_td, 0),
    percent_tds = (pass_td + rushing_td + receiving_td) / (team_passing_td + team_rushing_td),
    percent_yds = scrimmage_yds / team_scrimmage_yds,
    # adjust rb yards and tds by matching means for position
    adj_percent_yds = if_else(position == "RB", percent_yds + 0.36, percent_yds),
    adj_percent_tds = if_else(position == "RB", percent_tds + 0.31, percent_tds),
    # use rank to give points 
    rank_yds = rank(adj_percent_yds), # players with greater % of yds and tds get more points
    rank_tds = rank(adj_percent_tds), 
    rank_def = rank(defense_ppg_allowed), # players with worse defenses get more points
    team_points = rank_yds + rank_tds + 2*rank_def, # defense is doubled to hold same weight as 2 offensive stats
    # adjust point metric to include team stats
    adj_total_points = total_points + team_points
  )

# to standardize qb and rb percentages, since qbs will have more yds and tds than rbs
means_full_stats <- full_stats %>%
  group_by(position) %>%
  summarise(
    mean_pct_tds = mean(percent_tds),
    mean_pct_yds = mean(percent_yds)
    )

# simple data frame to view difference in individual points and points including team stats
metric_data <- full_stats %>%
  select(year, team, position, name, total_points, adj_total_points, approx_value) %>%
  mutate(diff = adj_total_points - total_points)
