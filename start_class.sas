/* ============================================================
   DS 7020 | START CLASS
   Run this at the start of every class. It downloads the course
   repo the first time and updates it every time after that.
   Save a copy in Files (Home) as start_class.sas
   ============================================================ */

%let repo = %sysget(HOME)/DS-7020-Intro-SAS-Programming;

data _null_;
  if fileexist("&repo") then rc = git_pull("&repo");
  else rc = git_clone("https://github.com/abrown9008/DS-7020-Intro-SAS-Programming.git", "&repo");
  put rc=;
run;

%include "&repo/setup.sas";
