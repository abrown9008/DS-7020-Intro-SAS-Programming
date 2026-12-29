/* ============================================================
   DS 7020 | WEEK 1: HOW SAS THINKS
   Reading: Chapters 1-2

   By the end of class you will be able to:
     1. Tell a DATA step from a PROC step
     2. Use the log to check what your program did
     3. Choose between temporary and permanent data sets
     4. Look at the structure and contents of a data set
     5. Spot a program that runs but gives a wrong answer

   FIRST: File > Save As, and save this in your DS7020-work folder.
   Run one section at a time: highlight it, then press F3.
   ============================================================ */

/* Run these two lines first */
%include "%sysget(HOME)/DS-7020-Intro-SAS-Programming/setup.sas";
%include "&repo/week-01-sas-basics/load-teams.sas";

/* You now have WORK.TEAM_SEASON: 30 NBA teams, one row each, for the
   2025-26 regular season. Every team played 82 games.           */


/* ===== PART 1: Two kinds of steps ============================
   A SAS program is a series of steps.

     DATA step   creates or changes a data set
     PROC step   does something with a data set: prints it,
                 summarizes it, sorts it

   A step is made of statements. Every statement ends with a
   semicolon. RUN tells SAS the step is finished.

   PREDICT before you run: which step will show you a report? How
   many teams do you think won more than half of their 82 games? */

data work.winners;
  set work.team_season;
  where wins > 41;
  win_pct = wins / 82;
run;

title "Teams That Won More Than Half Their Games";
proc print data=work.winners;
run;
title;

/* Reading the DATA step line by line:
     data   the data set to create
     set    the data set to read
     where  which rows to keep
     win_pct = ...   a new column, calculated for every row

   TITLE is a GLOBAL statement. It sits outside the steps and stays
   on until you change it or clear it with an empty TITLE.

   TRY IT: copy the program below this comment. Change it to keep
   teams with more than 50 wins, and change the title to match.  */




/* ===== PART 2: The log is your best friend ===================
   Results show you WHAT you made. The log tells you HOW it went.
   Run this step, then open the LOG tab.                         */

data work.west;
  set work.team_season;
  where conference = 'West';
run;

/* Find these three things in the log:
     1. How many observations were read?
     2. How many observations are in WORK.WEST?
     3. How many variables does it have?

   HABIT: after every DATA step, check those counts and ask, "Is
   that what I expected?"

   PREDICT: this step made no report. How do you know it worked?

   SAS words you will see:
     observation = row     variable = column     data set = table */


/* ===== PART 3: Where does the data live? =====================
   SAS keeps data sets in libraries. A full name has two parts:

       library.dataset

     WORK   temporary; emptied when your session ends
     NBA    permanent; it points to your DS7020-work folder
     SASHELP  practice data that comes with SAS

   If you leave off the library, SAS uses WORK. So WINNERS and
   WORK.WINNERS are the same data set.                           */

data nba.winners;
  set work.winners;
run;

/* EXPERIMENT
     1. Open Libraries on the left. Find WINNERS in WORK and in NBA.
     2. PREDICT: which one will survive if the session restarts?
     3. Open the More application options menu at the top right and
        choose Reset SAS Session.
     4. Run the %include line for setup.sas again (top of this file).
     5. Run each step below by itself.                           */

proc print data=nba.winners(obs=3);
run;

proc print data=work.winners(obs=3);
run;

/* What does the log say about the second one?

   Now run BOTH %include lines at the top again, so you have the
   data for Part 4.                                              */


/* ===== PART 4: Get to know a data set ========================
   Do this before you analyze anything. A data set has two parts:

     descriptor portion   facts ABOUT the data: PROC CONTENTS
     data portion         the values themselves: PROC PRINT      */

proc contents data=work.team_season varnum;
run;

/* From the report, find:
     1. The number of observations and variables
     2. Which variables are character and which are numeric
     3. The length of TEAM_ABBR

   SAS has only two variable types, character and numeric.       */

/* PROC PRINT shows everything unless you tell it not to */
title "Big Crowds";
proc print data=work.team_season noobs;
  where avg_attendance > 19500;
  var team_name conference avg_attendance;
run;
title;

/* VAR chooses columns and their order. WHERE chooses rows. NOOBS
   hides the row numbers.

   TRY IT: print the team name, wins and losses for teams with fewer
   than 25 wins.                                                 */




/* ===== PART 5: It ran. Is it right? ==========================
   Both programs below run with NO errors, and both are wrong.
   Use the log to work out why, then fix them.                   */

/* Mystery A: where did everybody go? */
data work.east;
  set work.team_season;
  where conference = 'east';
run;

/* Mystery B: why is GAMES empty? */
data work.games_played;
  set work.team_season;
  games = wins + loses;
run;

proc print data=work.games_played(obs=5);
  var team_name wins losses games;
run;

/* THE LESSON: a log with no errors only means SAS understood your
   instructions. It does not mean they were the right ones. Read the
   NOTES too.                                                    */


/* ===== PART 6: Your turn =====================================
   Pick one division: Atlantic, Central, Southeast, Northwest,
   Pacific or Southwest.

     a. Create NBA.MY_DIVISION with only the teams in it.
     b. Add WIN_PCT and one more column of your own.
     c. Check the log. Do you have the number of rows you expect?
     d. Print it with a title, showing only useful columns.

   Write your code between the ODS PDF lines, then run this whole
   section to save your report as a PDF. This is practice, so there
   is nothing to turn in.                                        */

ods pdf file="&mywork/week-01.pdf" startpage=no;

/* Your code: */




title;
ods pdf close;


/* ===== BEFORE YOU GO =========================================
   Answer these without looking back:
     1. What is the difference between WORK.TEAMS and NBA.TEAMS?
     2. Which procedure tells you a variable's type?
     3. Name one problem the log can reveal without an ERROR.

   FOR NEXT WEEK: read Chapters 2-4. We will bring in our own data
   and start Homework 1.                                         */
