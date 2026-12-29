/* ============================================================
   DS 7020 | START CLASS
   Run this at the start of every class. The first time, it clones
   YOUR FORK of the course repo. After that, it pulls updates I may
   send.

   Before class: on GitHub, open your fork and click "Sync fork".
   Save your copy in Files (Home) as start_class.sas
   ============================================================ */

/* Change this to your own GitHub username */
%let user_name = YOUR_USERNAME;

%let repo_name = DS-7020-Intro-SAS-Programming;
%let repo = %sysget(HOME)/&repo_name;

/* Clone your fork, or update it if it is already here */
data _null_;
  if "&user_name" = "YOUR_USERNAME" then
    put "ERROR: Change YOUR_USERNAME to your GitHub username, then run this again.";
  else do;
    if fileexist("&repo") then rc = git_pull("&repo");
    else rc = git_clone("https://github.com/&user_name/&repo_name..git", "&repo");
    put rc=;
    if not fileexist("&repo/setup.sas") then
      put "ERROR: The course files did not download. Check your username and that you forked the repo.";
  end;
run;

%include "&repo/setup.sas";
