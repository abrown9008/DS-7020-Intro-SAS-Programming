/* ============================================================
   DS 7020 | WEEK 0: GETTING STARTED
   Goal: run a program, read the log, fix an error, make a PDF.

   FIRST: File > Save As, and save this in your DS7020-work folder.
   To run one section, highlight it and press F3.
   ============================================================ */

%include "%sysget(HOME)/DS-7020-Intro-SAS-Programming/setup.sas";


/* ===== Part 1: Run something ================================
   SASHELP is a library of practice data that comes with SAS.
   Run this step. Then look at the RESULTS tab and the LOG tab. */

proc print data=sashelp.class;
run;


/* ===== Part 2: Read the log =================================
   The log uses three labels:
     NOTE     information; read these, they often reveal problems
     WARNING  SAS guessed at what you meant
     ERROR    a step did not work

   Run this step. How many observations did SAS read?
   How many are in the new data set?                            */

data work.teens;
  set sashelp.class;
  where age >= 13;
run;


/* ===== Part 3: Fix something ================================
   The program below has THREE mistakes.
     1. Copy it to the blank space under this comment.
     2. Run it and read the log from the TOP down.
     3. Fix the first problem, run it again, and repeat.

        proc print data=sashelp.clas
          var name age height;
          where age > 12;
        run

   Hint: a statement ends with a semicolon.                     */

/* Your corrected program: */




/* ===== Part 4: Make a PDF ===================================
   This is how you will turn in homework. Everything between the
   two ODS PDF statements goes into the file.

   Writing tip: in PROC ODSTEXT, put your text in double quotes,
   and avoid using double quotes, & and % inside the text.      */

ods pdf file="&mywork/week-00.pdf" startpage=no;

title "Week 0 Practice";

proc print data=sashelp.class;
  var name age height;
  where age >= 13;
run;

proc odstext;
  p "Replace this sentence with one thing the log told you today.";
run;

title;
ods pdf close;

/* Find week-00.pdf in your DS7020-work folder. Right-click it to
   download. If it is not listed, refresh the folder.            */
