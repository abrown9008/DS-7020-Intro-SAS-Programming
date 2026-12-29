/* ============================================================
   DS 7020 | SETUP
   Every program in this course starts by running this file.
   You do not need to edit it.
   ============================================================ */

%let home   = %sysget(HOME);
%let repo   = &home/DS-7020-Intro-SAS-Programming; /* course files: read only, please  */
%let data   = &repo/data;           /* the raw NBA files                */
%let mywork = &home/DS7020-work;    /* YOUR folder: save everything here */

/* Create your work folder the first time only */
data _null_;
  length newdir $ 300;
  if not fileexist("&mywork") then newdir = dcreate("DS7020-work", "&home");
run;

/* The NBA library points to your work folder */
libname nba "&mywork";

/* Keep column names simple: letters, numbers and underscores */
options validvarname=v7;

%put NOTE: DS 7020 setup finished. Your work folder is &mywork;
