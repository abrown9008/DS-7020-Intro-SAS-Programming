/* ============================================================
   DS 7020 | WEEK 1 DATA
   Creates WORK.TEAM_SEASON: one row per NBA team, 2025-26 regular
   season. The lesson runs this file for you. You will learn how to
   bring in your own data in Week 2.
   ============================================================ */

data work.team_season;
  length team_abbr $ 4 team_name $ 13 conference $ 4 division $ 9;
  infile datalines dsd;
  input team_abbr team_name conference division
        wins losses avg_attendance;
  datalines;
PHI,76ers,East,Atlantic,45,37,18997
BOS,Celtics,East,Atlantic,56,26,19156
NY,Knicks,East,Atlantic,53,29,19801
BKN,Nets,East,Atlantic,20,62,17412
TOR,Raptors,East,Atlantic,46,36,18833
MIL,Bucks,East,Central,32,50,16650
CHI,Bulls,East,Central,31,51,20244
CLE,Cavaliers,East,Central,52,30,19432
IND,Pacers,East,Central,19,63,16641
DET,Pistons,East,Central,60,22,19669
ATL,Hawks,East,Southeast,46,36,16356
MIA,Heat,East,Southeast,43,39,19709
CHA,Hornets,East,Southeast,44,38,18715
ORL,Magic,East,Southeast,45,37,18307
WSH,Wizards,East,Southeast,17,65,16107
UTAH,Jazz,West,Northwest,22,60,18186
DEN,Nuggets,West,Northwest,54,28,19826
OKC,Thunder,West,Northwest,64,18,18211
MIN,Timberwolves,West,Northwest,49,33,17837
POR,Trail Blazers,West,Northwest,42,40,17525
LAC,Clippers,West,Pacific,42,40,17647
SAC,Kings,West,Pacific,22,60,16140
LAL,Lakers,West,Pacific,53,29,18855
PHX,Suns,West,Pacific,45,37,17071
GS,Warriors,West,Pacific,37,45,18064
MEM,Grizzlies,West,Southwest,25,57,15415
DAL,Mavericks,West,Southwest,26,56,19288
NO,Pelicans,West,Southwest,26,56,16476
HOU,Rockets,West,Southwest,52,30,18058
SA,Spurs,West,Southwest,62,20,18578
;
run;
