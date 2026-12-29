/* ============================================================
   DS 7020 | WEEK 3: EXCEL FILES AND SPLITTING DATA
   Reading: Chapter 4

   By the end of class you will be able to:
     1. Read an Excel sheet in two different ways
     2. Handle a sheet that does not start with column names
     3. Send rows to different data sets with OUTPUT
     4. Prove that no rows were lost
     5. Export your results to Excel and CSV

   FIRST: File > Save As, and save this in your DS7020-work folder.
   Run one section at a time: highlight it, then press F3.
   ============================================================ */

/* Run these three lines first */
%include "%sysget(HOME)/DS-7020-Intro-SAS-Programming/setup.sas";
%let week2 = &repo/week-02-importing-data;
%let week3 = &repo/week-03-excel-and-output;


/* ===== WARM-UP: Import from memory ===========================
   Without looking at last week's lesson, write a PROC IMPORT step:

     Read     "&week2/big_games.csv"
     Create   NBA.BIG_GAMES
     Avoid    the 20-row trap

   You should get 133 observations. We use this data set in Part 4,
   so make sure it works. Stuck? Look at Week 2, Part 3.         */




/* ===== PART 1: Excel with PROC IMPORT ========================
   Look for team_stats.xlsx in the week-03-excel-and-output folder.
   It has two sheets: Offense and Defense. PROC IMPORT reads one
   sheet at a time.                                              */

proc import datafile="&week3/team_stats.xlsx"
    out=work.offense
    dbms=xlsx
    replace;
  sheet="Offense";
  getnames=yes;
run;

proc contents data=work.offense varnum;
run;

/* What is different from a CSV import?
     dbms=xlsx   the file type is now Excel
     sheet=      which sheet to read; without it, you get the first
     GUESSINGROWS is not used for Excel files

   In Excel, the column names are Points Per Game and 3P Pct. What
   are they called in SAS? SAS replaced the spaces, because
   setup.sas turned on VALIDVARNAME=V7. A name also can't start with
   a number. Use the SAS names in your code:                     */

title "Teams Averaging 118 or More Points";
proc print data=work.offense noobs;
  where points_per_game >= 118;
  var team points_per_game fg_pct;
run;
title;


/* ===== PART 2: Excel as a library ============================
   There is a second way. A LIBNAME statement with the XLSX engine
   treats the WORKBOOK like a library and each SHEET like a data
   set. The path points to the file, not to a folder.            */

libname stats xlsx "&week3/team_stats.xlsx";

proc contents data=stats._all_ nods;
run;

data work.offense2;
  set stats.offense;
run;

libname stats clear;

/* Always CLEAR the libref when you finish. Until you do, SAS can
   keep the file locked.

   If a sheet name has a space, write it as a name literal, with
   quotes and the letter n:   set stats.'Team Offense'n;

   DISCUSS: when would you choose each method? You will need an
   answer for Homework 1.                                        */


/* ===== PART 3: A messy sheet =================================
   Real spreadsheets are made for people, not for SAS. Import the
   Defense sheet the usual way and look at the result.           */

proc import datafile="&week3/team_stats.xlsx"
    out=work.defense
    dbms=xlsx
    replace;
  sheet="Defense";
  getnames=yes;
run;

proc print data=work.defense(obs=6);
run;

/* Someone put a title in the first row and left the second row
   blank. The real column names are in row 3. RANGE= tells SAS which
   cells to read: sheet name, a dollar sign, then the cells.     */

proc import datafile="&week3/team_stats.xlsx"
    out=work.defense
    dbms=xlsx
    replace;
  range="Defense$A3:E33";
  getnames=yes;
run;

/* TRY IT: do the three checks from last week. Then print the teams
   that allowed fewer than 110 points per game.                  */




/* ===== PART 4: Split data with OUTPUT ========================
   At the end of a DATA step, SAS writes the current row for you. If
   you write an OUTPUT statement, SAS stops doing that. Now YOU
   decide when a row is written, and where it goes.

   Do teams win when a player scores 40?

   PREDICT: how many rows will be in each data set?              */

data work.wins
     work.losses(keep=game_date player_name opponent points);
  set nba.big_games;
  if result = 'Win' then output work.wins;
  else if result = 'Loss' then output work.losses;
run;

/* Things to notice:
     - The DATA statement names BOTH data sets
     - KEEP= in parentheses changes only the data set it follows
     - IF makes a decision about each row; ELSE IF is checked only
       when the first test is false

   THE ROW CHECK: read the log and do the math.

       rows read = rows in WINS + rows in LOSSES

   If they don't match, rows disappeared.

   TRY IT: use ONE DATA step to split NBA.TRIPLE_DOUBLES, from Week
   2, into two data sets:

     NBA.TD_JOKIC    games by Nikola Jokic
     NBA.TD_OTHERS   everyone else, keeping only the date, player,
                     points, rebounds and assists

   Then do the row check.                                        */




/* ===== PART 5: Send it back out ==============================
   Your boss doesn't use SAS. The XLSX engine can also CREATE a
   workbook, with one sheet for each data set.                   */

libname report xlsx "&mywork/big_games_report.xlsx";

data report.wins;
  set work.wins;
run;

data report.losses;
  set work.losses;
run;

libname report clear;

/* Find the file in your DS7020-work folder, download it and open it.
   Does it have two sheets?

   For a CSV file, use PROC EXPORT. It is PROC IMPORT in reverse: */

proc export data=work.wins
    outfile="&mywork/big_game_wins.csv"
    dbms=csv
    replace;
run;


/* ===== PART 6: Mystery programs ==============================
   Neither program gives an error. Both are wrong.               */

/* Mystery A: do the row check. Where did the rows go? */
data work.guards
     work.centers;
  set nba.big_games;
  if position = 'Guard' then output work.guards;
  else if position = 'center' then output work.centers;
run;

/* Mystery B: why is FG_PCT empty? The formula is right. */
data work.shooting;
  set nba.big_games(obs=5);
  output;
  fg_pct = fgm / fga;
run;

proc print data=work.shooting;
  var player_name fgm fga fg_pct;
run;


/* ===== PART 7: Homework 1 studio =============================
   You now have everything you need to finish:

     Question 3     Read Excel two ways
     Question 8     Split the data (remember the row check!)
     Question 9     Export to Excel
     Question 10    Your player

   Before you submit:
     1. Reset your SAS session and run the WHOLE program.
     2. Read the log from top to bottom.
     3. Open the PDF. Are your explanations there?
     4. Read homework/rubric.md. Did you answer every part?

   Homework 1 is due Saturday, January 30 at 11:59 PM.           */


/* ===== BEFORE YOU GO =========================================
   Answer these without looking back:
     1. What does LIBNAME with the XLSX engine point to?
     2. You split 500 rows into groups of 300 and 180. What should
        you do next?
     3. Why does it matter where you put OUTPUT in a DATA step?

   FOR NEXT WEEK: read Chapter 5, on finding and fixing errors.  */
