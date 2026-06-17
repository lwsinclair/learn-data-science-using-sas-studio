# Jenner compatibility checks

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
holds one example program from this repository, adapted into a small
self-contained bundle that runs on the Jenner SAS-compatible API.

## What's in here

```
jenner-check/
├── README.md                 # this file
├── run_jenner.sh             # mac/linux runner (Windows: run_jenner.bat)
├── run_jenner.sas            # equivalent runner for a local SAS session
├── t001_print_cars/
│   ├── script.sas            # the book program under test
│   ├── autoexec.sas          # sets obs=100 and seeds the sample data inline
│   ├── expected/             # log.txt, output.txt, and chart URLs from a passing run
│   ├── expected.json         # the fields the runner pins on each run
│   └── meta.json             # which book program this came from
└── t002_… through t010_…
```

Each bundle is named after the program it exercises:

| bundle | program | what it runs |
|--------|---------|--------------|
| t001_print_cars            | Program 2.1 | `PROC PRINT` of `SASHELP.CARS` |
| t002_sgplot_hbar_type      | Program 2.2 | `PROC SGPLOT` horizontal bar, mean MPG by type |
| t003_sql_europeancars      | Program 5.1 | `PROC SQL` `CREATE TABLE ... WHERE` |
| t004_datastep_select       | Program 5.3 | DATA step `SELECT(age)` group-select |
| t005_datastep_do_loop      | Program 5.5 | iterative `DO` with `OUTPUT` |
| t006_datalines_nyc         | Program 3.4 | two `DATALINES` DATA steps |
| t007_infile_exam           | Program 2.6 | delimited `INFILE` read |
| t008_subset_if_voters      | Program 6.6 | subsetting `IF` split into Democrat/Republican |
| t009_retain_agegroup_voters| Program 6.9 | `RETAIN`, conditional `DELETE`, age-group `IF/ELSE` |
| t010_sgplot_scatter_wages  | Program 3.1 | `PROC SGPLOT` scatter of average hourly wage by age |

The original programs read data from SAS Studio paths like
`/folders/myfolders/...`. So each bundle runs anywhere, the matching
sample data from this repo's `Datasets/` folder is seeded inline by the
bundle's `autoexec.sas`; the analysis in `script.sas` is the book's.

## How to run it

From inside this directory, with `bash` and `curl` (both ship with macOS
12+ and every mainstream Linux distro):

```bash
cd jenner-check
./run_jenner.sh --all          # run every bundle
./run_jenner.sh t001_print_cars # run just one
```

Windows: use `run_jenner.bat`, or run `run_jenner.sh` under WSL. You can
also paste any `script.sas` into the hosted workspace at
[jenneranalytics.com](https://jenneranalytics.com).

## Don't want future PRs from us?

Reply to the pull request with `no-more-prs` (case-insensitive) anywhere
in a comment, or open an issue titled `jenner-check: opt out`, and we'll
stop sending automated PRs.
