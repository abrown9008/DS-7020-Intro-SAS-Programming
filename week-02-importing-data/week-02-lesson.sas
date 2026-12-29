/* ============================================================
   DS 7020 | WEEK 2: BRINGING IN YOUR OWN DATA
   Reading: Chapters 2-4

   By the end of class you will be able to:
     1. Tell SAS where a file or library lives
     2. Import comma and other delimited files with PROC IMPORT
     3. Check that an import worked, even with a clean log
     4. Create a new data set with only the rows and columns you need

   FIRST: File > Save As, and save this in your DS7020-work folder.
   Run one section at a time: highlight it, then press F3.
   ============================================================ */

/* Run these two lines first */
%include "%sysget(HOME)/DS-7020-Intro-SAS-Programming/setup.sas";
%let week2 = &repo/week-02-importing-data;

/* Today's files, both from the 2025-26 NBA regular season:
     big_games.csv        every game where a player scored 40 or more
     triple_doubles.txt   every game where a player reached 10 or more
                          in three of: points, rebounds, assists,
                          steals, blocks                         */


/* ===== WARM-UP: Read the error ===============================
   Copy this program below the comment and run it. The error names a
   word that is spelled correctly. What is really wrong?

        data work.girls
          set sashelp.class;
          where sex = 'F';
        run;

   HINT: when an error makes no sense, look at the line ABOVE it.*/




/* ===== PART 1: Where is it? ==================================
   SAS runs on a computer in the cloud, not on yours. To use a file,
   you give SAS its full path on that computer.

   setup.sas saved some paths for you as macro variables. An & means
   "put the saved text here." %PUT writes a message in the log.  */

%put The course files are in &repo;
%put My work folder is &mywork;

/* To find any path yourself: right-click the file or folder in
   Files (Home), choose Properties, and copy the Location.

   LIBNAME gives a FOLDER a nickname, called a libref. Librefs can
   be 1 to 8 characters long.                                    */

libname mylib "&mywork";

proc contents data=mylib._all_ nods;
run;

/* PREDICT: MYLIB and NBA point to the same folder. If you clear
   MYLIB, is your data deleted?                                  */

libname mylib clear;

proc print data=nba.winners(obs=3);
run;

/* RULES FOR PATHS
     - Put them in double quotes, so & works
     - Upper and lowercase matter: Data and data are different
     - A libref points to a folder. PROC IMPORT needs a file.    */


/* ===== PART 2: Import a CSV file =============================
   Open big_games.csv in the week-02-importing-data folder to see
   what it looks like. The first row has the column names.       */

proc import datafile="&week2/big_games.csv"
    out=work.big_games
    dbms=csv
    replace;
  getnames=yes;
run;

/* Line by line:
     datafile=   the file to read
     out=        the SAS data set to create
     dbms=       the type of file
     replace     overwrite the data set if it already exists
     getnames=   use the first row as column names

   Look at the log. PROC IMPORT wrote a whole DATA step for you!

   THREE CHECKS AFTER EVERY IMPORT
     1. Log: is the number of rows what you expected? The file has
        133 rows of data.
     2. PROC CONTENTS: are the types and lengths sensible?
     3. PROC PRINT: do the values look right?                    */

proc contents data=work.big_games varnum;
run;

proc print data=work.big_games(obs=10);
run;

/* PREDICT: any problems so far?                                 */


/* ===== PART 3: The 20-row trap ===============================
   Shai Gilgeous-Alexander had several 40-point games. How many?  */

proc print data=work.big_games;
  where player_name = 'Shai Gilgeous-Alexander';
run;

/* What happened? Check the log, then look for him this way: */

proc print data=work.big_games(firstobs=100);
  var player_name game_date points;
run;

/* PROC IMPORT reads only the first 20 rows to guess each column's
   type and length. The names in those rows were short, so SAS made
   PLAYER_NAME too short for the rest of the file. The import gave
   no error and no warning.

   THE FIX: tell SAS to check every row before it guesses.       */

proc import datafile="&week2/big_games.csv"
    out=work.big_games
    dbms=csv
    replace;
  getnames=yes;
  guessingrows=max;
run;

proc print data=work.big_games;
  where player_name = 'Shai Gilgeous-Alexander';
  var game_date player_name opponent points;
run;

/* TRY IT: run PROC CONTENTS again. What was the length of
   PLAYER_NAME before, and what is it now?

   HABIT: use GUESSINGROWS=MAX unless a file is so large that it
   takes too long.                                               */




/* ===== PART 4: Your turn, a different delimiter ==============
   Not every file uses commas. Open triple_doubles.txt. What
   character separates the columns?

   For any delimiter other than a comma or a tab, use
        dbms=dlm
   and add this statement, with your character in the quotes:
        delimiter='?';

     a. Import triple_doubles.txt into NBA.TRIPLE_DOUBLES.
     b. Do the three checks. The file has 136 rows of data.
     c. Which player appears most often? Scroll and make a guess.
        We will learn to count in Chapter 15.                    */




/* ===== PART 5: Keep only what you need =======================
   You already know the DATA step. Here are more ways to choose rows
   and columns.                                                  */

data nba.fifty_club;
  set work.big_games(drop=home_away fg3m fg3a);
  where points >= 50;
  fg_pct = fgm / fga;
run;

title "The 50-Point Club";
proc print data=nba.fifty_club noobs;
  var game_date player_name opponent points fg_pct;
run;
title;

/* KEEP= and DROP= in parentheses choose columns.

   CHOOSING ROWS WITH WHERE
     Equal              where result = 'Win';
     Not equal          where result ne 'Win';
     In a list          where position in ('Guard', 'Center');
     Not in a list      where position not in ('Guard', 'Center');
     Two conditions     where points >= 50 and result = 'Loss';
     Blank or missing   where cylinders is missing;

   The last one works for character and numeric columns:         */

proc print data=sashelp.cars;
  where cylinders is missing;
  var make model cylinders;
run;

/* TRY IT: from WORK.BIG_GAMES, create WORK.TOUGH_LOSS with games
   where the player scored 45 or more and the team lost. Keep only
   the date, player, opponent and points.

   PREDICT the number of rows before you run it. Did the log
   agree?                                                        */




/* ===== PART 6: Mystery imports ===============================
   Mystery A. This runs with no errors. But look at the report: are
   these triple-doubles? Read the NOTES in the log.              */

proc import datafile="&week2/triple_doubles.txt"
    out=work.big_games
    dbms=dlm;
  delimiter=';';
  getnames=yes;
  guessingrows=max;
run;

title "Triple-Doubles?";
proc print data=work.big_games(obs=5);
run;
title;

/* Mystery B. This one gives an ERROR on purpose. The file is there,
   so why can't SAS find it?                                     */

proc import datafile="&week2/Big_Games.csv"
    out=work.mystery_b
    dbms=csv
    replace;
  getnames=yes;
run;


/* ===== PART 7: Homework 1 studio =============================
   Open homework/homework-1/homework-1.sas and Save As into your
   DS7020-work folder. You now know enough for these questions:

     Question 1        Import the CSV
     Question 2        Import the text file
     Questions 4-7     Find what is wrong with the data

   Next week covers Excel files and splitting data, which you need
   for Questions 3, 8 and 9. Question 10 uses your work from
   Question 8.

   Start with Question 1. The other questions depend on it.      */


/* ===== BEFORE YOU GO =========================================
   Answer these without looking back:
     1. A clean log says the import worked. Name two more checks.
     2. What does GUESSINGROWS=MAX do?
     3. What happens if you forget REPLACE?

   FOR NEXT WEEK: finish Chapter 4, especially the sections on
   Excel. Homework 1 is due Saturday, January 30 at 11:59 PM.    */
