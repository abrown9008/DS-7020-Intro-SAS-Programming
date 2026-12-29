/* ============================================================
   DS 7020 | HOMEWORK 1: THREE FILES, THREE FORMATS
   Chapters 1-4 | 100 points
   Due Saturday, January 30, 2027 at 11:59 PM in D2L

   NAME:
   ============================================================

   SCENARIO
   You just joined an NBA front office as a data analyst. Three
   vendors sent files for the 2025-26 regular season:

     player_games.csv   one row per player per game
     games.txt          one row per scheduled game, split by |
     teams.xlsx         two sheets: Teams and Standings

   Nobody has checked them. Before anyone builds a model, your job
   is to get the files into SAS and report what is wrong with them.
   See data/README.md in the course repo for column definitions.

   HOW TO WORK
     1. File > Save As: save this in your DS7020-work folder.
     2. Write your code in the marked spaces.
     3. Put written answers in the PROC ODSTEXT steps. Avoid
        double quotes, & and % inside your text.
     4. Run the WHOLE program, then read the log top to bottom.

   TURN IN: this .sas file and the PDF it creates.

   AI TOOLS: allowed as a learning aid, as described in the
   syllabus. You must be able to run and explain every line. */

%include "%sysget(HOME)/DS-7020-Intro-SAS-Programming/setup.sas";

/* Change LASTNAME to your last name, with no spaces */
%let me = LASTNAME;

ods pdf file="&mywork/hw1_&me..pdf" startpage=no;
title "DS 7020 Homework 1: &me";


/* ===== Question 1: Import the CSV (15 points) ================
   a. Use PROC IMPORT to read "&data/player_games.csv" into
      WORK.FIRST_TRY. Do not use a GUESSINGROWS statement.
   b. Import it again into NBA.PLAYER_GAMES. This time add the
      statement   guessingrows=max;   (this may take a minute)
   c. Run PROC CONTENTS on both data sets.
   d. In your written answer: which character variables have
      different lengths in the two versions? What happens to the
      team abbreviation UTAH in WORK.FIRST_TRY? Did the log warn
      you?                                                       */

/* ===== Q1 Code ===== */


/* ===== Q1 Written answer ===== */
proc odstext;
  p "Q1: Type your answer here.";
run;


/* ===== Question 2: Import the text file (10 points) ==========
   Import "&data/games.txt" into NBA.GAMES. The columns are
   separated by the | character, so use DBMS=DLM and a DELIMITER
   statement. Use what you learned in Question 1. Then run
   PROC CONTENTS.                                                */

/* ===== Q2 Code ===== */



/* ===== Question 3: Read the Excel file two ways (15 points) ==
   a. Use PROC IMPORT to read the Teams sheet of
      "&data/teams.xlsx" into NBA.TEAMS.
   b. Use a LIBNAME statement with the XLSX engine and a DATA step
      to read the Standings sheet into NBA.STANDINGS. Clear the
      libref when you finish.
   c. Print both data sets.
   d. In your written answer: name one advantage of each method. */

/* ===== Q3 Code ===== */


/* ===== Q3 Written answer ===== */
proc odstext;
  p "Q3: Type your answer here.";
run;


/* ===== Question 4: Audit the data (20 points) ================
   a. The PROC FREQ step below is written for you. Remove the
      comment markers and run it. How many different teams appear?
      Which ones are not in NBA.TEAMS, and what event are they
      from?
   b. Print the rows of NBA.GAMES where STATUS is not FINAL. What
      are the scores? How would those rows affect an average?
   c. Print GAME_ID, GAME_DATE, TEAM_ABBR and POINTS for the rows of
      NBA.PLAYER_GAMES where PLAYER_NAME is missing. How many are
      there, and what do they have in common?
   d. Print 10 rows where DID_NOT_PLAY is false. Look at REASON.
      Would you trust REASON on its own to tell you who sat out?
      Hint: OBS= is a data set option.                           */

/* ===== Q4 Code ===== */

* proc freq data=nba.player_games;
*   tables team_abbr;
* run;


/* ===== Q4 Written answer ===== */
proc odstext;
  p "Q4a: Type your answer here.";
  p "Q4b: Type your answer here.";
  p "Q4c: Type your answer here.";
  p "Q4d: Type your answer here.";
run;


/* ===== Question 5: Split the data (20 points) ================
   Write ONE DATA step that reads NBA.PLAYER_GAMES and creates two
   data sets:

     NBA.PLAYED    rows where DID_NOT_PLAY is false
     NBA.SAT_OUT   rows where DID_NOT_PLAY is true

   Requirements:
     - Remove the All-Star teams you found in Question 4.
     - Use explicit OUTPUT statements.
     - NBA.SAT_OUT should keep only GAME_ID, GAME_DATE, PLAYER_ID,
       PLAYER_NAME, TEAM_ABBR and REASON.

   In your written answer, give the number of observations and
   variables in each data set, from the log.                     */

/* ===== Q5 Code ===== */


/* ===== Q5 Written answer ===== */
proc odstext;
  p "Q5: Type your answer here.";
run;


/* ===== Question 6: Export to Excel (10 points) ===============
   Use a LIBNAME statement with the XLSX engine to create
   "&mywork/hw1_&me..xlsx" with two sheets: SAT_OUT (from Question
   5) and TEAMS (from Question 3). Clear the libref when you
   finish, then open the file to check it.                       */

/* ===== Q6 Code ===== */



/* ===== Question 7: Your player (10 points) ===================
   Choose any player in NBA.PLAYED.
   a. Print that player's first 10 games. Show the date, opponent,
      minutes, points, rebounds and assists.
   b. Write two or three sentences describing what you see.
   c. Name one question about this player that you could NOT answer
      without joining a second file. Which file, and which column
      would link them?                                           */

/* ===== Q7 Code ===== */


/* ===== Q7 Written answer ===== */
proc odstext;
  p "Q7: Type your answer here.";
run;


title;
ods pdf close;

/* ===== BEFORE YOU SUBMIT =====================================
   [ ] I ran the whole program in a new session
   [ ] The log has no errors, and I read the warnings and notes
   [ ] My PDF opens and shows my written answers
   [ ] I uploaded both the .sas file and the PDF to D2L          */
