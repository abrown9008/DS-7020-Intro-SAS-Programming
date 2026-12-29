# DS 7020: Intro SAS for Data Science

**Kennesaw State University | Spring 2027 | Dr. Austin Brown**
Tuesdays, 12:30 to 3:15 PM, Atrium 2229

All semester you will work with one real data source: every player, in every game, of the 2025-26 NBA regular season. You will import it, clean it, join it and report on it. You don't need to know basketball.

## Start here: one-time setup

1. Create a free account at [SAS OnDemand for Academics](https://welcome.oda.sas.com/) and open **SAS Studio**.
2. Create a free [GitHub account](https://github.com/join) if you don't have one.
3. Click **Fork** at the top right of this page, then **Create fork**. Keep the repo name the same. You now have your own copy.
4. In your fork, open [`start_class.sas`](start_class.sas) and copy all of the code.
5. In SAS Studio, open a new program and paste the code. Change `YOUR_USERNAME` to your GitHub username, and save it in **Files (Home)** as `start_class.sas`.
6. Run it. Refresh **Files (Home)**. You should see two new folders:

| Folder | What it is for |
|---|---|
| `DS-7020-Intro-SAS-Programming` | Course files, cloned from your fork. Open them, but don't save changes here. |
| `DS7020-work` | Your folder. Save all of your work here. |

7. Open `DS-7020-Intro-SAS-Programming/week-00-getting-started/getting-started.sas` and work through it.

## Every class

1. On GitHub, open your fork and click **Sync fork**, then **Update branch**. This brings in anything new from the main course repo.
2. In SAS Studio, run your saved `start_class.sas` to pull those files.
3. Open the day's program from `DS-7020-Intro-SAS-Programming`.
4. Use **Save As** to put your copy in `DS7020-work` before you change anything.

## Materials

| Week | Topic | Program |
|---|---|---|
| 0 | Getting started | [getting-started.sas](week-00-getting-started/getting-started.sas) |
| 1 | How SAS thinks: steps, the log and libraries | [week-01-lesson.sas](week-01-sas-basics/week-01-lesson.sas) |
| 2 | Bringing in your own data | [week-02-lesson.sas](week-02-importing-data/week-02-lesson.sas) |
| 3 | Excel files and splitting data | [week-03-lesson.sas](week-03-excel-and-output/week-03-lesson.sas) |
| 4 | _Coming soon_ | |

## Homework

Submit your `.sas` file and PDF in D2L. See [how homework is graded](homework/rubric.md). Don't upload homework to your fork, because forks of this repo are public.

| Homework | Topic | Due | Program |
|---|---|---|---|
| 1 | Three files, three formats | Saturday, January 30, 11:59 PM | [homework-1.sas](homework/homework-1/homework-1.sas) |
| 2 to 5 | _Coming soon_ | | |

## Data

See the [data dictionary](data/README.md) for every file and column, plus source and license.

## If something goes wrong

- **New files are missing:** sync your fork on GitHub first, then run `start_class.sas` again.
- **The first clone fails:** check that your username is spelled correctly and that your fork has the same name as the course repo.
- **The `DS-7020-Intro-SAS-Programming` folder won't update:** save anything you need into `DS7020-work`, delete the `DS-7020-Intro-SAS-Programming` folder, and run `start_class.sas` again.
- **"Libref NBA is not assigned":** your session restarted. Run `start_class.sas` again.
- **Still stuck:** email abrow708@kennesaw.edu with your program and the log.
