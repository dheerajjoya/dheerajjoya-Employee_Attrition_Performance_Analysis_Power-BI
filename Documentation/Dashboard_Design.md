# Phase 3: Dashboard design and implementation

## Status and working file
The editable candidate is PowerBI/Phase3/Employee_Attrition_Analysis.pbip. It retains the 36-column, 15-measure model from Phase 2, with 35 authored Power BI visual containers across 3 pages. The existing validated PowerBI/Employee_Attrition_Analysis.pbix remains unchanged. All three pages rendered; PBI-18–29 passed. PBI-30 evidence files remain partial. Saved, reopened and refreshed PowerBI/Phase3/Employee_Attrition_Analysis.pbix.

## Design objective
Use a consistent 1280 x 720 canvas, dark navy titles, teal measures, white chart cards and neutral background. Each page has four dropdown slicers (Department, JobRole, Age Group, OverTime). All have a common sync group so selections should persist across pages. Report notes explain the snapshot metric, denominator, source currency limitation and non-causal interpretation. The actual dataset contains no termination reason or calendar date. Avoid the Attrition slicer because it can make the within-status denominator misleading.

## Page 1 - Overview
| Visual | Type | Data | Interpretation |
|---|---|---|---|
| Total headcount | Card | Total Employees | 1470 unfiltered |
| Employees left | Card | Attrition Count | 237 unfiltered |
| Recorded active | Card | Active Employees | 1233 unfiltered |
| Attrition proportion | Card | Attrition Rate | 16.12% unfiltered |
| Average monthly income | Card | Average Monthly Income | 6502.93 source units |
| Workforce by department | Clustered bar | Department, Total Employees | Compare group sizes |
| Attrition proportion by department | Clustered bar | Department, Attrition Rate | Compare group rates, not counts |
| Attrition proportion by overtime | Clustered bar | OverTime, Attrition Rate | 30.53% Yes, 10.44% No |
| Attrition proportion by tenure | Clustered column | Tenure Group, Attrition Rate | Chronological groups |
Hover rate charts to inspect total and leaver count in tooltips.

## Page 2 - Demographics
| Visual | Type | Field/measure | Expected |
|---|---|---|---|
| Attrition proportion by age group | Column | Age Group, Attrition Rate | 35.77%, 19.14%, 9.19%, 11.50%, 17.02% in ascending ages |
| Employee distribution by age group | Column | Age Group, Total Employees | 123, 606, 468, 226, 47 |
| Attrition proportion by gender | Bar | Gender, Attrition Rate | Female 87/588 = 14.80%; Male 150/882 = 17.01% |
| Attrition proportion by marital status | Bar | MaritalStatus, Attrition Rate | Divorced 10.09%; Married 12.48%; Single 25.53% |
Group counts and rate denominators are essential to avoid misleading comparisons.

## Page 3 - Performance
| Visual | Type | Field/measure |
|---|---|---|
| Monthly income vs performance rating | Scatter | Details: EmployeeNumber, X: Average Monthly Income, Y: Average Performance Rating, Legend: Department, tooltips: Average Tenure and Average Years Since Promotion |
| Performance rating distribution | Column | PerformanceRating, Total Employees |
| Attrition by job satisfaction | Column | JobSatisfaction, Attrition Rate |
| Attrition by tenure band | Column | Tenure Group, Attrition Rate |
Averaging income and rating for each unique employee is equivalent to that employee's raw values. The dataset has only two ratings (3 and 4), so many points overlap. The chart does not establish a causal relationship. 1,244 have rating 3, 226 rating 4. TrainingTimesLastYear measures number of occasions, not hours. No currency is established.

## Beginner Desktop steps (manual fallback and intentional design)
1. Open the candidate PBIP. Refresh using Home > Refresh. The path should already point at the local dataset. Wait until all visuals populate.
2. To add a page manually, click the + at the bottom and double-click the tab to rename. Select blank canvas > Format page > Canvas settings, choose 16:9 (1280×720).
3. In Report View choose a Card visual. Drag an explicit measure (calculator icon) from the Data pane to the Value/Data field. Repeat. Select each card > Format visual > Callout value / Data label > Display units None. Format Attrition Rate as Percentage 2 decimals from Measure tools. Do not sum EmployeeNumber or average percentage measures.
4. For clustered bar select chart type, Category/Y-axis = department, age group, gender, etc.; X-axis/Values = measure. For clustered column X-axis = category, Y-axis = measure. Use chart menu > Sort axis and select relevant rate or age/tenure ascending. Turn on labels where readable, use descriptive title, and add Total Employees and Attrition Count to tooltips.
5. Select Scatter chart. Drag Average Monthly Income to X and Average Performance Rating to Y. Drag EmployeeNumber to Details/Values (unique key, do not summarize) and Department to Legend. Include Average Tenure and Average Years Since Promotion as tooltips. If all employees reduce to one point per department, fix grouping by EmployeeNumber. Check rating distribution totals against the CSV.
6. Add four slicers on every page. Drag one column to each, select Format visual > Slicer settings > Style Dropdown. Select View > Sync slicers; check that each same-field group has Sync and Visible enabled across all three pages. Open Format > Edit interactions and confirm slicers filter each chart/card. Clear each slicer using its eraser.
7. Check overview, demographics and performance with all filters cleared. Run tests in Testing/Test_Cases.md. Save a candidate PBIX inside PowerBI/Phase3 only after verifying visuals; do not overwrite the validated Phase 2 PBIX until Phase 3 passes.
8. Capture your own images in Screenshots for each page and selected filters. No sample screenshot is valid evidence.

References: [Power BI report project files](https://learn.microsoft.com/power-bi/developer/projects/projects-report), [Microsoft chart and scatter authoring](https://github.com/microsoft/skills-for-fabric/blob/main/skills/powerbi-report-cli/references/authoring/cartesian.md), [Microsoft slicer authoring](https://github.com/microsoft/skills-for-fabric/blob/main/skills/powerbi-report-cli/references/authoring/slicers.md).
