/* ============================================================
   DS 7020 | HOMEWORK 1: THREE FILES, THREE FORMATS
   Chapters 1-4 | 10 questions, 1 point each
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
     2. Write your code under each Code line.
     3. Type explanations inside the PROC ODSTEXT steps. Avoid
        double quotes, & and % inside your text.
     4. Run the WHOLE program, then read the log top to bottom.
     5. Do not change or delete the ===== lines.

   GRADING: see homework/rubric.md in the course repo. Answer every
   part. A question with a blank part earns 0.50 at most.

   TURN IN: this .sas file and the PDF it creates.

   AI TOOLS: allowed as a learning aid, as described in the
   syllabus. You must be able to run and explain every line.    */

%include "%sysget(HOME)/DS-7020-Intro-SAS-Programming/setup.sas";

/* Change LASTNAME to your last name, with no spaces */
%let me = LASTNAME;

ods pdf file="&mywork/hw1_&me..pdf" startpage=no;
title "DS 7020 Homework 1: &me";


/* ===== Question 1: Import the CSV [Code + Explanation] =======
   a. Use PROC IMPORT to read "&data/player_games.csv" into
      WORK.FIRST_TRY. Do not use a GUESSINGROWS statement.
   b. Import it again into NBA.PLAYER_GAMES. This time add the
      statement   guessingrows=max;   (this may take a minute)
   c. Run PROC CONTENTS on both data sets.

   EXPLAIN: Which character variables have different lengths in the
   two versions? What happens to the team abbreviation UTAH in
   WORK.FIRST_TRY? Did the log warn you?                         */

/* ===== Q1 Code ===== */



/* ===== Q1 Explanation ===== */
proc odstext;
  p "Q1: Type your answer here.";
run;


/* ===== Question 2: Import the text file [Code Only] ==========
   Import "&data/games.txt" into NBA.GAMES. The columns are
   separated by the | character, so use DBMS=DLM and a DELIMITER
   statement. Use what you learned in Question 1. Then run
   PROC CONTENTS.                                                */

/* ===== Q2 Code ===== */



/* ===== Question 3: Read Excel two ways [Code + Explanation] ==
   a. Use PROC IMPORT to read the Teams sheet of
      "&data/teams.xlsx" into NBA.TEAMS.
   b. Use a LIBNAME statement with the XLSX engine and a DATA step
      to read the Standings sheet into NBA.STANDINGS. Clear the
      libref when you finish.
   c. Print both data sets.

   EXPLAIN: Name one advantage of each method.                   */

/* ===== Q3 Code ===== */



/* ===== Q3 Explanation ===== */
proc odstext;
  p "Q3: Type your answer here.";
run;


/* ===== Question 4: Who are these teams? [Explanation Only] ===
   The code is written for you. After you finish Question 1, remove
   the asterisk at the start of each line and run it.

   EXPLAIN: How many different teams appear? Which ones are not in
   NBA.TEAMS, and what event are they from?                      */

/* ===== Q4 Provided code ===== */

* proc freq data=nba.player_games;
*   tables team_abbr;
* run;

/* ===== Q4 Explanation ===== */
proc odstext;
  p "Q4: Type your answer here.";
run;


/* ===== Question 5: Unusual games [Code + Explanation] ========
   Print the rows of NBA.GAMES where STATUS is not FINAL.

   EXPLAIN: How many are there, and what are the scores? How would
   those rows affect an average score?                           */

/* ===== Q5 Code ===== */



/* ===== Q5 Explanation ===== */
proc odstext;
  p "Q5: Type your answer here.";
run;


/* ===== Question 6: Missing names [Code + Explanation] ========
   Print GAME_ID, GAME_DATE, TEAM_ABBR and POINTS for the rows of
   NBA.PLAYER_GAMES where PLAYER_NAME is missing.

   EXPLAIN: How many are there, and what do they have in common? */

/* ===== Q6 Code ===== */



/* ===== Q6 Explanation ===== */
proc odstext;
  p "Q6: Type your answer here.";
run;


/* ===== Question 7: Can you trust it? [Code + Explanation] ====
   Print the first 10 rows of NBA.PLAYER_GAMES where DID_NOT_PLAY is
   false. Include PLAYER_NAME, DID_NOT_PLAY, REASON and MINUTES.
   Hint: OBS= is a data set option.

   EXPLAIN: Would you trust REASON on its own to tell you who sat
   out? Use your output as evidence.                             */

/* ===== Q7 Code ===== */



/* ===== Q7 Explanation ===== */
proc odstext;
  p "Q7: Type your answer here.";
run;


/* ===== Question 8: Split the data [Code + Explanation] =======
   Write ONE DATA step that reads NBA.PLAYER_GAMES and creates two
   data sets:

     NBA.PLAYED    rows where DID_NOT_PLAY is false
     NBA.SAT_OUT   rows where DID_NOT_PLAY is true

   Requirements:
     - Remove the teams you found in Question 4.
     - Use explicit OUTPUT statements.
     - NBA.SAT_OUT should keep only GAME_ID, GAME_DATE, PLAYER_ID,
       PLAYER_NAME, TEAM_ABBR and REASON.

   EXPLAIN: From the log, how many observations and variables are in
   each data set? How do you know that no other rows were lost?  */

/* ===== Q8 Code ===== */



/* ===== Q8 Explanation ===== */
proc odstext;
  p "Q8: Type your answer here.";
run;


/* ===== Question 9: Export to Excel [Code Only] ===============
   Use a LIBNAME statement with the XLSX engine to create
   "&mywork/hw1_&me..xlsx" with two sheets: SAT_OUT (from Question
   8) and TEAMS (from Question 3). Clear the libref when you
   finish, then open the file to check it.                       */

/* ===== Q9 Code ===== */



/* ===== Question 10: Your player [Code + Explanation] =========
   Choose any player in NBA.PLAYED. Print that player's first 10
   games. Show the date, opponent, minutes, points, rebounds and
   assists.

   EXPLAIN:
     a. In two or three sentences, describe what you see.
     b. Name one question about this player that you could NOT
        answer without joining a second file. Which file, and which
        column would link them?                                  */

/* ===== Q10 Code ===== */



/* ===== Q10 Explanation ===== */
proc odstext;
  p "Q10a: Type your answer here.";
  p "Q10b: Type your answer here.";
run;


/* ===== End of homework ===== */
title;
ods pdf close;

/* BEFORE YOU SUBMIT
   [ ] I answered every part of every question
   [ ] I ran the whole program in a new session
   [ ] The log has no errors, and I read the warnings and notes
   [ ] My PDF opens and shows my explanations
   [ ] I uploaded both the .sas file and the PDF to D2L          */
