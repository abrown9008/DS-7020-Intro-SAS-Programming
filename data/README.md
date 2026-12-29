# NBA data, 2025-26 regular season

Three files that describe the same season. They are meant to be joined. **They contain problems on purpose**, so check before you trust them.

| File | One row is | Rows | Format |
|---|---|---|---|
| `player_games.csv` | One player in one game | 32,294 | Comma separated |
| `games.txt` | One scheduled game | 1,239 | Separated by `\|` |
| `teams.xlsx` | One team | 30 per sheet | Excel, sheets `Teams` and `Standings` |

**How they link:** `game_id` connects players to games. `team_abbr` (or `team_id`) connects players to teams. In `games.txt`, the team columns start with `home_` or `away_`.

## player_games.csv

| Column | Meaning |
|---|---|
| `game_id`, `game_date` | Game identifier and date (YYYY-MM-DD) |
| `player_id`, `player_name`, `position` | Player identifier, name and listed position |
| `team_id`, `team_abbr`, `opp_abbr` | Player's team, and the opponent |
| `home_away`, `starter` | `home` or `away`; `true` or `false` |
| `did_not_play`, `reason` | `true` or `false`; the source's stated reason |
| `minutes`, `points` | Minutes played and points scored |
| `fgm`, `fga` | Field goals made and attempted |
| `fg3m`, `fg3a` | Three-pointers made and attempted |
| `ftm`, `fta` | Free throws made and attempted |
| `oreb`, `dreb`, `reb` | Offensive, defensive and total rebounds |
| `ast`, `stl`, `blk`, `tov`, `pf` | Assists, steals, blocks, turnovers, personal fouls |
| `plus_minus` | Team's scoring margin while the player was on the court |

## games.txt

| Column | Meaning |
|---|---|
| `game_id`, `game_date` | Game identifier and date (MM/DD/YYYY) |
| `status` | `FINAL` or `POSTPONED` |
| `home_team_id`, `home_abbr`, `home_score` | Home team and its score |
| `away_team_id`, `away_abbr`, `away_score` | Away team and its score |
| `attendance`, `arena`, `city` | Reported attendance and location |
| `notes` | Special events and rescheduling notes; usually blank |

## teams.xlsx

- **Teams:** `team_id`, `team_abbr`, `city`, `team_name`, `conference`, `division`
- **Standings:** `team_abbr`, `wins`, `losses`

## Source and license

This applies to every NBA file in this repo, including the ones in the weekly folders.

Data come from [SportsDataverse hoopR-nba-data](https://github.com/sportsdataverse/hoopR-nba-data) (originally ESPN), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changes for this course: columns were selected, renamed and sorted; the three file formats were created; conference and division were added; and wins and losses were calculated from the game results.
