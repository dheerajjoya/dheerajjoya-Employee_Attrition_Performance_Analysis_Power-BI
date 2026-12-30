# Phase 1: Data acquisition and cleaning in Power BI Desktop
**Goal:** load the exact CSV as one employee-level table named Employees. No data is invented, imputed or deleted. The independent source audit is complete. Power Query execution must be confirmed in Windows Power BI Desktop.

## 1. Prepare your computer (5 minutes)
1. Extract this ZIP into a short path such as `C:\TCS\Employee-Attrition-Analysis` (avoid deeply nested folders).
2. Keep the Dataset CSV unchanged. If you have Python 3.10+, open PowerShell in the extracted project folder and run `python Scripts/validate_dataset.py`; the supplied JSON is the audit result already calculated on the uploaded bytes. Python is optional for using Power BI.
3. Install or open free [Power BI Desktop](https://learn.microsoft.com/power-bi/fundamentals/desktop-get-the-desktop). Start a new blank report. Save as `PowerBI/Employee_Attrition_Analysis.pbix` using File > Save as. It is fine that the file is blank at first.
4. Locate Home, Data/Table view, Model view, Report view, and Transform data. Power BI uses **Power Query** to transform imported data before loading it into the model. DAX calculations come in the next phase.

## 2. Import and inspect raw source
1. In Power BI Desktop, click **Home > Get data > Text/CSV**. Browse to `Dataset/HR_Employee_Attrition.csv`.
2. In preview, confirm comma delimiter, UTF-8 (65001), the first row containing names such as Age, Attrition, Department and EmployeeNumber, and correct columns. Click **Transform Data**, not Load.
3. If names are Column1, Column2 etc., use Home > Use First Row as Headers; skip if already promoted. The Queries pane lists the source query. Rename it **Employees** (right click or Query Settings > Name).
4. In Power Query Editor, open **View > Column quality**, **Column distribution**, **Column profile**. At bottom left change profiling based on top 1,000 rows to **entire data set**. Select individual columns to view distribution. See [official data profiling instructions](https://learn.microsoft.com/en-us/power-query/data-profiling-tools).
5. Inspect Attribute/column headers and types; see Data_Dictionary.md. Check Attrition and OverTime show only Yes/No. EmployeeNumber must have 1,470 distinct and unique keys; compare independent audit. For easier row count, duplicate/reference the query temporarily, use Transform > Count Rows, then delete only the temporary check query. Capture the profile and row count as evidence.

## 3. Apply a reproducible cleaning recipe
Choose ONE approach. Approach A is quickest and uses the supplied M script; Approach B teaches the operations manually. Do not apply both to the same query.

### A. Paste the prepared M query (recommended)
1. In Power Query Editor, use Home > Manage Parameters > New Parameter. Name **DatasetPath**, type **Text**, current value the full Windows path to the CSV (e.g., C:\TCS\Employee-Attrition-Analysis\Dataset\HR_Employee_Attrition.csv). Required can be ticked. Use your actual extracted path.
2. Select **Employees** in Queries, click Home > Advanced Editor, and replace the existing content with all of `PowerBI/Employees.m` (including let/in). Click Done.
3. Applied Steps appear on the right. Select each to observe how it modifies data: Source reads CSV; Headers promotes column names; Types sets whole numbers/text; Cleaned trims text; RequiredKeys/Validated enforce valid keys and attrition categories; CheckConstants verifies constants; RemovedConstants removes them; AgeSort/AgeGroup and TenureSort/TenureGroup create bands. If an error appears do not skip it; review the source, path and types. This script has not yet been executed in Power BI.
4. Ensure there are **36** fields and **1,470** rows after the transformations. Inspect the EmployeeNumber and Attrition distributions again, including no blanks/errors. No Unknown/Invalid band should appear. This step verifies actual M execution.

### B. Learn the equivalent GUI transformations (optional alternative)
1. Select a column, then its type icon in the header. Use **Whole Number** for all 26 numeric source columns, **Text** for the nine category columns (Attrition, BusinessTravel, Department, EducationField, Gender, JobRole, MaritalStatus, Over18, OverTime). EmployeeNumber is a number used as an identifier, never summed. Confirm no conversion errors.
2. Ctrl-select the nine text columns; Transform > Format > Trim; then Transform > Format > Clean. Trimming removes spaces at either end; Clean removes non-printing characters. Audit found zero surrounding whitespace; no label substitution necessary.
3. Open the Attrition and OverTime filter lists. Confirm Yes and No only. Do not select one status, since both are needed for rate denominator. Profile blanks and duplicates; do not replace blanks with zero. Check duplicate ID using a temporary Reference query (right-click Employees > Reference; Group By EmployeeNumber > Count Rows and filter Count >1, expected empty). Remove temporary query after confirming; do not delete employee rows.
4. Select EmployeeCount, Over18, StandardHours (all constants confirmed) with Ctrl; Home > Remove Columns. These do not vary and cannot explain differences. Keep the raw copy unchanged.
5. Select Add Column > Custom Column. Name `Age Group Sort`, paste:
   `if [Age] = null or [Age] < 18 or [Age] > 120 then 99 else if [Age] <= 25 then 1 else if [Age] <= 35 then 2 else if [Age] <= 45 then 3 else if [Age] <= 55 then 4 else 5`
   Set Whole Number. The upper guard of 120 is a general human-age plausibility check; actual ages are 18–60.
6. Add Custom Column `Age Group` with formula:
   `if [Age Group Sort] = 1 then "18-25" else if [Age Group Sort] = 2 then "26-35" else if [Age Group Sort] = 3 then "36-45" else if [Age Group Sort] = 4 then "46-55" else if [Age Group Sort] = 5 then "56+" else "Unknown/Invalid"`
   Set Text.
7. Add Custom Column `Tenure Group Sort`:
   `if [YearsAtCompany] = null or [YearsAtCompany] < 0 or ([TotalWorkingYears] <> null and [YearsAtCompany] > [TotalWorkingYears]) then 99 else if [YearsAtCompany] <= 1 then 1 else if [YearsAtCompany] <= 5 then 2 else if [YearsAtCompany] <= 10 then 3 else 4`
   Set Whole Number.
8. Add Custom Column `Tenure Group`: 
   `if [Tenure Group Sort] = 1 then "0-1" else if [Tenure Group Sort] = 2 then "2-5" else if [Tenure Group Sort] = 3 then "6-10" else if [Tenure Group Sort] = 4 then "11+" else "Unknown/Invalid"`
   Set Text. Inspect distribution.
9. Check Query Settings shows **Employees**. Capture Applied Steps and profile. Click **Home > Close & Apply** to load the cleaned table into the Power BI model; wait for refresh completion. Save PBIX. In Table view select Employees to verify.

## 4. Cleaning log (source audit results vs. runtime)
| Check | Source count | Treatment/reason | Expected after cleaning | Power Query actual |
|---|---:|---|---|---|
| Missing cells | 0 | No imputation | 0 | Not run |
| Duplicate full rows | 0 | Keep all | 0 | Not run |
| Duplicate EmployeeNumber | 0 | Distinct key checked | 0 | Not run |
| Whitespace issues | 0 | Trim/Clean text | 0 | Not run |
| Invalid Attrition | 0 | Keep both labels | 0 | Not run |
| Age outside 18–60 observed | 0 | Keep valid; flag general invalid | 0 unknown/invalid | Not run |
| MonthlyIncome ≤0 | 0 | No correction | 0 | Not run |
| Tenure > total work years | 0 | Flag if encountered | 0 | Not run |
| Role/manager/promotion years > company tenure | 0 | Retain meaningful zero values | 0 | Not run |
| Constant columns | 3 | Remove redundant columns | 32 originals retained | Not run |
| Derived groups & sort | 0 | Add four columns | +4 | Not run |

## 5. Gate 1: validate before modeling
| Expected | Verified independently |
|---|---:|
| Raw rows | 1,470 |
| Raw columns | 35 |
| Cleaned rows (expected) | 1,470 |
| Cleaned columns (expected) | 36 |
| Unique EmployeeNumber | 1,470 |
| Attrition Yes / No | 237 / 1,233 |
| Distinct age groups (counts) | 18-25: 123; 26-35: 606; 36-45: 468; 46-55: 226; 56+: 47 |
| Tenure groups (counts) | 0-1: 215; 2-5: 561; 6-10: 448; 11+: 246 |

The expected cleaned counts are computed from the planned transformation, not a claim that Power Query has run. Compare them with Power BI. If errors occur capture the precise error and fix, then repeat. Save actual evidence as Screenshots/01_raw_profile.png, 02_cleaned_steps.png and 03_employees_table.png (no personal identifiers visible in screenshots intended for public sharing). Send the screenshots and confirm the row/column counts before Phase 2.
