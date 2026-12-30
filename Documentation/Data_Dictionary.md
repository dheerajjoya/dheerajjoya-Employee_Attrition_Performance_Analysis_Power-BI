# Data dictionary: audited source fields

Every field below was inspected over the full 1,470 rows. Missing = blank or null. Type is inferred by exact integer parsing or text classification. Source names are preserved. No sample combines values from an identifiable employee.

| Source field | Meaning | Type | Example/range | Missing (n, %) | Distinct | Model action |
|---|---|---|---|---|---:|---|
| Age | Age in years | Whole number | 18 to 60 | 0, 0.0% | 43 | Age Group, demographic, average |
| Attrition | Recorded departure status | Text | No | 0, 0.0% | 2 | Attrition measures |
| BusinessTravel | Travel frequency category | Text | Non-Travel | 0, 0.0% | 3 | Retain; hide if unused |
| DailyRate | Daily rate (source units) | Whole number | 102 to 1499 | 0, 0.0% | 886 | Retain; hide if unused |
| Department | Organization department | Text | Human Resources | 0, 0.0% | 3 | Slicer and breakdown |
| DistanceFromHome | Distance from home (unit unconfirmed) | Whole number | 1 to 29 | 0, 0.0% | 29 | Retain; hide if unused |
| Education | Ordinal education code | Whole number | 1 to 5 | 0, 0.0% | 5 | Retain; hide if unused |
| EducationField | Education discipline | Text | Human Resources | 0, 0.0% | 6 | Optional demographics |
| EmployeeCount | Constant row indicator | Whole number | 1 to 1 | 0, 0.0% | 1 | Drop constant |
| EmployeeNumber | Unique employee record key | Whole number | [unique key] | 0, 0.0% | 1470 | Distinct count and scatter grain |
| EnvironmentSatisfaction | Ordinal environment satisfaction score | Whole number | 1 to 4 | 0, 0.0% | 4 | Retain; hide if unused |
| Gender | Source gender category | Text | Female | 0, 0.0% | 2 | Demographics & slicer |
| HourlyRate | Hourly rate (source units) | Whole number | 30 to 100 | 0, 0.0% | 71 | Retain; hide if unused |
| JobInvolvement | Ordinal involvement score | Whole number | 1 to 4 | 0, 0.0% | 4 | Optional analysis |
| JobLevel | Ordinal job level | Whole number | 1 to 5 | 0, 0.0% | 5 | Retain; hide if unused |
| JobRole | Recorded role | Text | Healthcare Representative | 0, 0.0% | 9 | Slicer, breakdown, tooltips |
| JobSatisfaction | Ordinal job satisfaction score | Whole number | 1 to 4 | 0, 0.0% | 4 | Optional chart |
| MaritalStatus | Source marital category | Text | Divorced | 0, 0.0% | 3 | Required demographics |
| MonthlyIncome | Monthly income (source units) | Whole number | 1009 to 19999 | 0, 0.0% | 1349 | Income card and scatter |
| MonthlyRate | Monthly rate; distinct from income | Whole number | 2094 to 26999 | 0, 0.0% | 1427 | Retain; hide if unused |
| NumCompaniesWorked | Number of companies worked | Whole number | 0 to 9 | 0, 0.0% | 10 | Retain; hide if unused |
| Over18 | Constant over-18 flag | Text | Y | 0, 0.0% | 1 | Drop constant |
| OverTime | Overtime category | Text | No | 0, 0.0% | 2 | Comparison and slicer |
| PercentSalaryHike | Salary hike in percentage points | Whole number | 11 to 25 | 0, 0.0% | 15 | Retain; hide if unused |
| PerformanceRating | Ordinal performance category (3/4 observed) | Whole number | 3 to 4 | 0, 0.0% | 2 | Scatter and distribution |
| RelationshipSatisfaction | Ordinal relationship score | Whole number | 1 to 4 | 0, 0.0% | 4 | Retain; hide if unused |
| StandardHours | Constant standard hours | Whole number | 80 to 80 | 0, 0.0% | 1 | Drop constant |
| StockOptionLevel | Stock option code | Whole number | 0 to 3 | 0, 0.0% | 4 | Retain; hide if unused |
| TotalWorkingYears | Total career years | Whole number | 0 to 40 | 0, 0.0% | 40 | Retain; hide if unused |
| TrainingTimesLastYear | Training occasions last year, not hours | Whole number | 0 to 6 | 0, 0.0% | 7 | Mean count measure |
| WorkLifeBalance | Ordinal work-life score | Whole number | 1 to 4 | 0, 0.0% | 4 | Retain; hide if unused |
| YearsAtCompany | Tenure in years | Whole number | 0 to 40 | 0, 0.0% | 37 | Tenure card and groups |
| YearsInCurrentRole | Years in current role | Whole number | 0 to 18 | 0, 0.0% | 19 | Retain; hide if unused |
| YearsSinceLastPromotion | Elapsed years since last promotion | Whole number | 0 to 15 | 0, 0.0% | 16 | Mean elapsed years |
| YearsWithCurrManager | Years with current manager | Whole number | 0 to 17 | 0, 0.0% | 18 | Retain; hide if unused |

## Derived columns (Power Query)
| Column | Type | Definition |
|---|---|---|
| Age Group | Text | 18-25, 26-35, 36-45, 46-55, 56+; invalid/missing separately flagged |
| Age Group Sort | Whole number | 1 to 5; 99 for Unknown/Invalid |
| Tenure Group | Text | 0-1, 2-5, 6-10, 11+; invalid separately flagged |
| Tenure Group Sort | Whole number | 1 to 4; 99 for Unknown/Invalid |

Model count: 35 original - 3 constants + 4 derived = 36 columns. See Source_Validation.json for all distinct counts, ranges and category values.
