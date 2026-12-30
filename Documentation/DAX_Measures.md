# Phase 2: DAX measure catalogue

DAX (Data Analysis Expressions) calculates values within report filter context. A measure recomputes when a slicer or chart selection changes. A calculated column stores a value per employee. Our unique-key audit supports DISTINCTCOUNT.

## Create measures manually if needed
1. In Report view select Employees in the Data pane. Right-click Employees > New measure, or use Modeling > New measure.
2. Paste one definition below into the formula bar. Press Enter. Repeat for each measure.
3. Select each measure; choose Measure tools > Format, whole number, decimal number (two decimals), or Percentage (two decimals). Do not multiply a fraction by 100 and also format as percentage.
4. The PBIP model includes all measures; skip manual creation if present. Optional TMDL fallback: open TMDL view and paste Add_Measures.tmdl after Employees exists, Preview > Apply.
5. In DAX Query View run Validate_Measures.dax and compare outputs independently. [Microsoft measures tutorial](https://learn.microsoft.com/en-us/power-bi/desktop-tutorial-create-measures).

## Measures and source-calculated expectations

### Total Employees
```dax
Total Employees =
DISTINCTCOUNT ( Employees[EmployeeNumber] )
```
Unique employee records in filter context.
- Format: #,0. Independent CSV expected (no filters): **1,470**.

### Attrition Count
```dax
Attrition Count =
COALESCE ( CALCULATE ( [Total Employees], KEEPFILTERS ( Employees[Attrition] = "Yes" ) ), 0 )
```
Number of recorded leavers in selected population.
- Format: #,0. Independent CSV expected (no filters): **237**.
- CALCULATE adjusts evaluation context; KEEPFILTERS intersects status with existing filters. COALESCE shows zero when no matching records exist.

### Active Employees
```dax
Active Employees =
COALESCE ( CALCULATE ( [Total Employees], KEEPFILTERS ( Employees[Attrition] = "No" ) ), 0 )
```
Number of records labelled No.
- Format: #,0. Independent CSV expected (no filters): **1,233**.
- CALCULATE adjusts evaluation context; KEEPFILTERS intersects status with existing filters. COALESCE shows zero when no matching records exist.

### Attrition Rate
```dax
Attrition Rate =
DIVIDE ( [Attrition Count], [Total Employees] )
```
Leavers / all employees in filter context; blank when population empty.
- Format: 0.00%. Independent CSV expected (no filters): **16.12%**.
- DIVIDE returns blank when there is no population; that is not the same as a zero rate.

### Average Monthly Income
```dax
Average Monthly Income =
AVERAGE ( Employees[MonthlyIncome] )
```
Average original monthly income units, currency not established.
- Format: #,0.00. Independent CSV expected (no filters): **6,502.93**.
- Computes the arithmetic mean of nonblank values in the selected population; no missing cells were found. Ordinal mean is descriptive only.

### Average Age
```dax
Average Age =
AVERAGE ( Employees[Age] )
```
Mean age in years.
- Format: 0.00. Independent CSV expected (no filters): **36.92**.
- Computes the arithmetic mean of nonblank values in the selected population; no missing cells were found. Ordinal mean is descriptive only.

### Average Tenure
```dax
Average Tenure =
AVERAGE ( Employees[YearsAtCompany] )
```
Mean company tenure in years.
- Format: 0.00. Independent CSV expected (no filters): **7.01**.
- Computes the arithmetic mean of nonblank values in the selected population; no missing cells were found. Ordinal mean is descriptive only.

### Average Performance Rating
```dax
Average Performance Rating =
AVERAGE ( Employees[PerformanceRating] )
```
Mean of ordinal ratings; interpret alongside counts.
- Format: 0.00. Independent CSV expected (no filters): **3.15**.
- Computes the arithmetic mean of nonblank values in the selected population; no missing cells were found. Ordinal mean is descriptive only.

### Average Years Since Promotion
```dax
Average Years Since Promotion =
AVERAGE ( Employees[YearsSinceLastPromotion] )
```
Mean elapsed years, not calendar-year subtraction.
- Format: 0.00. Independent CSV expected (no filters): **2.19**.
- Computes the arithmetic mean of nonblank values in the selected population; no missing cells were found. Ordinal mean is descriptive only.

### Average Training Count
```dax
Average Training Count =
AVERAGE ( Employees[TrainingTimesLastYear] )
```
Mean number of training occasions last year; not hours.
- Format: 0.00. Independent CSV expected (no filters): **2.80**.
- Computes the arithmetic mean of nonblank values in the selected population; no missing cells were found. Ordinal mean is descriptive only.

### Overtime Employees
```dax
Overtime Employees =
COALESCE ( CALCULATE ( [Total Employees], KEEPFILTERS ( Employees[OverTime] = "Yes" ) ), 0 )
```
Employee records reporting overtime.
- Format: #,0. Independent CSV expected (no filters): **416**.
- CALCULATE adjusts evaluation context; KEEPFILTERS intersects status with existing filters. COALESCE shows zero when no matching records exist.

### Overtime Rate
```dax
Overtime Rate =
DIVIDE ( [Overtime Employees], [Total Employees] )
```
Overtime employees divided by selected employee population.
- Format: 0.00%. Independent CSV expected (no filters): **28.30%**.
- DIVIDE returns blank when there is no population; that is not the same as a zero rate.

### Average Job Satisfaction
```dax
Average Job Satisfaction =
AVERAGE ( Employees[JobSatisfaction] )
```
Mean numeric category code; ordinal interpretation.
- Format: 0.00. Independent CSV expected (no filters): **2.73**.
- Computes the arithmetic mean of nonblank values in the selected population; no missing cells were found. Ordinal mean is descriptive only.

### Average Job Involvement
```dax
Average Job Involvement =
AVERAGE ( Employees[JobInvolvement] )
```
Mean numeric category code; ordinal interpretation.
- Format: 0.00. Independent CSV expected (no filters): **2.73**.
- Computes the arithmetic mean of nonblank values in the selected population; no missing cells were found. Ordinal mean is descriptive only.

### Average Salary Hike Percent
```dax
Average Salary Hike Percent =
DIVIDE ( AVERAGE ( Employees[PercentSalaryHike] ), 100 )
```
Converts source percentage points to percentage.
- Format: 0.00%. Independent CSV expected (no filters): **15.21%**.
- Computes the arithmetic mean of nonblank values in the selected population; no missing cells were found. Ordinal mean is descriptive only.

## Manual cross-checks (not DAX engine results)
- All employees: 237 / 1,470 = 16.12%; 1,233 + 237 = 1,470.
- Sales: 92 / 446 = 20.63%; average monthly income 6,959.17 units.
- R&D: 133 / 961 = 13.84%. Human Resources: 12 / 63 = 19.05%.
- Overtime Yes: 127 / 416 = 30.53%; No: 110 / 1,054 = 10.44%.
- Rating 3: 1,244; rating 4: 226. Mean rating = (3×1,244 + 4×226)/1,470 = 3.1537.

Avoid an Attrition status slicer on main dashboards: selecting only leavers makes within-selected-status proportion 100%. Use department, gender, age, role or overtime. Snapshot attrition is not annual turnover. Training count is not hours; elapsed promotion years already exist. Currency unconfirmed.

Full precision: Testing/Phase2_Expected_Measures.json. Power BI execution remains pending.
