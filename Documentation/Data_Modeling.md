# Phase 2: Semantic model
A semantic model is the collection of tables, relationships, metadata and calculations used by Power BI. This sample has one row per employee. One imported **Employees** table is sufficient; creating artificial dimensions or a Date table would add unnecessary relationships. There are no calendar dates. No relationship cardinality or filter direction is applicable. EmployeeNumber is the unique key (1,470 distinct). The 36 fields include four age/tenure-band and sort columns; see Data_Dictionary.md.

## Fast path: open the generated Power BI project
1. Extract the entire ZIP to a short Windows path such as C:\TCS. Keep the .Report and .SemanticModel directories together.
2. Open PowerBI/Employee_Attrition_Analysis.pbip using current Power BI Desktop. The model and 15 measures are already authored. Overview includes five starter KPI cards; Demographics and Performance are named page shells for Phase 3. No data cache is included; cards may be blank until refresh.
3. Home > Transform data > Edit parameters (or Transform data > Manage Parameters in Power Query). Change **DatasetPath** to the full path of the extracted Dataset/HR_Employee_Attrition.csv. Click OK and Close & Apply or Refresh. If asked choose a suitable local-file privacy level; do not disable privacy globally.
4. In Table view verify Employees has 1,470 rows and 36 columns, no errors. In Model view confirm one Employees table and no relationship arrows. Click Age Group > Column tools > Sort by column > Age Group Sort; likewise Tenure Group by Tenure Group Sort. These sort settings are already defined, so verify them. EmployeeNumber is a Whole Number, never sum it.
5. In Report view check the five starter KPI cards against DAX_Measures.md. Open DAX Query View (left-side icon), paste PowerBI/Validate_Measures.dax and click Run. Compare overall and department-level result tables. If only one EVALUATE is supported per query, run separately.
6. File > Save As > Power BI Desktop file (*.pbix). Save as PowerBI/Employee_Attrition_Analysis.pbix. Preserve PBIP for Git and PBIX for private submission.

Microsoft documents the [Power BI Project format](https://learn.microsoft.com/power-bi/developer/projects/projects-overview) and confirms that conversion to PBIX requires File > Save As in Desktop. Generated metadata passed public JSON schema checks, not Power BI runtime checks: the current environment is Linux. If opening or refreshing fails, capture the error rather than marking tests passed.

## Manual fallback
Open your Phase 1 PBIX or a blank Power BI report. Follow Data_Cleaning.md to create Employees, then use Modeling > New measure for each DAX definition in DAX_Measures.md. Optional: if your current Desktop supports TMDL view, paste Add_Measures.tmdl only after Employees exists, preview then apply the measures. Use Column tools to sort age/tenure groups. Save and validate.

## Gate 2 evidence
- Verify Phase 1 row count and types, screenshot Applied Steps.
- Model view: Employees only, key EmployeeNumber; 36 columns, 15 measures; no relationship needed.
- Verify unfiltered totals and Sales-specific values, sort grouping columns.
- Save and reopen PBIX. Record actual test results; capture Screenshots/04_model.png and 05_dax_validation.png.
