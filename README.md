# HR Data Cleaning in MySQL

Data cleaning and preparation pipeline for a Human Resources dataset (**22,214** rows and **13** columns) using MySQL.

## Overview
This project cleans raw HR records so the data is consistent and ready for SQL analysis and BI reporting (such as Power BI or Tableau).

## Key Cleaning Steps
1. **Identifier & Initial Inspection:** Checked `gender` values and renamed the primary ID column to `emp_id`.
2. **Date Standardization (`birthdate` & `hire_date`):** Parsed mixed date formats into `YYYY-MM-DD` and cast both columns to `DATE`.
3. **Century Correction:** Adjusted future birth dates resulting from two-digit year parsing back by 100 years (`DATE_SUB(..., INTERVAL 100 YEAR)`).
4. **Termination Dates (`termdate`):** Converted non-empty timestamps to `DATE` and set empty values to `'0000-00-00'`.
5. **Age Calculation:** Added an `age` column computed via `TIMESTAMPDIFF(YEAR, birthdate, CURDATE())` and placed it after `birthdate`.

## Project Structure
* `HR_leanning.sql` (or `hr_cleaning.sql`) — SQL cleaning and transformation script.
* `Human Resources.csv` — Raw HR dataset.
* `README.md` — Project documentation.

## How to Run
1. Create a database/schema in MySQL (e.g., `hr_project`) and import the CSV file into table `hr`.
2. Run the SQL cleaning script in MySQL Workbench or CLI.
3. Verify the final table using `SELECT * FROM hr;`.
