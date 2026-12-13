# Personal Expense Tracker and Budget Dashboard

A beginner-friendly data analytics project based on **Project No. 9** in the college project list.

## Folder structure
- `data/` — sample expense and budget CSVs
- `python/expense_analysis.py` — cleaning, categorisation, monthly/category summaries, budget check
- `outputs/` — generated cleaned data and summary CSVs
- `oracle/expense_tracker_oracle.sql` — Oracle tables, views, queries, PL/SQL budget procedure
- `powerbi/POWER_BI_BUILD_GUIDE.md` — dashboard steps and DAX measures
- `report/PROJECT_REPORT.md` — report content

## Run Python
Install Python 3.9+ and pandas:
```bash
pip install pandas
python python/expense_analysis.py
```
The script writes summary files into `outputs/`.

## Oracle
Open the SQL script in Oracle SQL Developer. Create the tables and views, import the two CSV files using the Import Data wizard, then run the analysis queries and PL/SQL test block. Enable DBMS Output to see the budget check result.

## Power BI
Follow `powerbi/POWER_BI_BUILD_GUIDE.md` to import the data, create relationships and measures, build the visuals, and save `Expense_Tracker_Dashboard.pbix`.

## Important note
All supplied transactions are synthetic sample data. Replace them with your own non-sensitive records if needed. Do not upload bank statements or sensitive financial information to a public repository.
