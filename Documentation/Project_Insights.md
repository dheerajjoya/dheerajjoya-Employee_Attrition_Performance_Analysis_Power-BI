# Project insights (source-validated; dashboard figures reconciled)

Analysis date: 29 December 2026. Each finding uses the actual 1,470-row IBM HR CSV. Population: all 1,470 unique employee records, unless indicated. 237 are recorded as leavers; 1,233 as non-leavers. Overall attrition proportion: 237 / 1,470 = 16.12%. This is a snapshot proportion, not annual turnover or a measure of actual TCS employees. Rates compare the number of leavers in each group to that group's employee count.

The independent audit and Phase 2 DAX checks support the metrics. Phase 3 chart rendering and key interactions verified on 29 December. Standalone screenshot paths remain to be added; source graphs are not screenshots.

## Finding 1 - Overtime is associated with higher observed attrition
- Evidence: 127 / 416 (30.53%) among employees reporting overtime, compared with 110 / 1,054 (10.44%) among those not reporting overtime; difference 20.09 percentage points.
- Chart: Overview > Attrition proportion by overtime; clear all slicers.
- Interpretation: The overtime group has a higher observed attrition proportion in this sample. Workload, job role, tenure and compensation could confound the comparison.
- Next step: Review aggregate scheduling and workload patterns across comparable roles; investigate whether workload support and staffing practices differ. Do not infer that overtime causes departure.
- Power BI visual: verified live; standalone screenshot file pending.

## Finding 2 - Retention is weaker in the earliest tenure group
- Evidence: 75 / 215 (34.88%) at 0-1 years vs 20 / 246 (8.13%) at 11+ years. The middle groups are 87 / 561 (15.51%) at 2-5 years and 55 / 448 (12.28%) at 6-10 years.
- Charts: Overview and Performance > Attrition by tenure band.
- Interpretation: The pattern is consistent with shorter-tenure employees being more frequently recorded as leavers; it may also reflect survivorship and differences in job composition.
- Next step: Compare onboarding, role expectations and early-career support across roles. A longitudinal cohort is needed to estimate actual retention over time.
- Power BI visual: verified live; standalone screenshot file pending.

## Finding 3 - Department rates and counts tell different stories
- Evidence: Sales 92 / 446 (20.63%), Human Resources 12 / 63 (19.05%), Research & Development 133 / 961 (13.84%).
- Chart: Overview > Attrition by department and Workforce by department.
- Interpretation: Sales has the highest group proportion, while R&D has the largest absolute number of leavers. Human Resources is a relatively small group, making its rate less stable.
- Next step: Prioritise both proportion and headcount in departmental review; compare job roles and tenure before choosing improvements.
- Power BI visual: verified live; standalone screenshot file pending.

## Finding 4 - Age groups differ, with small groups requiring care
- Evidence: 44 / 123 (35.77%) for ages 18-25 vs 43 / 468 (9.19%) for ages 36-45. Other bands: 116 / 606 (19.14%) for 26-35, 26 / 226 (11.50%) for 46-55, and 8 / 47 (17.02%) for 56+.
- Chart: Demographics > Attrition proportion by age group and Employee distribution by age group.
- Interpretation: Different rates warrant a review of career stage, role mix and tenure. The small 56+ group is especially sensitive to a few records.
- Next step: Investigate aggregate employee experience using fair, non-discriminatory methods; never use age or gender to decide an individual's employment.
- Power BI visual: verified live; standalone screenshot file pending.

## Finding 5 - Income and performance rating show little linear association
- Evidence: independently calculated Pearson r = -0.01712 across all employees (approximately zero). Ratings are ordinal and limited to 3 and 4: 1,244 and 226 records respectively. Average monthly income is 6,537.27 source units at rating 3 and 6,313.89 at rating 4.
- Chart: Performance > Monthly income vs performance rating and rating distribution.
- Interpretation: There is no meaningful linear association in this sample; two rating bands and overlapping points limit the analysis. A zero or near-zero coefficient does not rule out other relationships.
- Next step: Explore job level, role, remuneration policy and rating consistency; use appropriate methods for ordinal data and do not use the scatter to rank individuals.
- Power BI visual: verified live; standalone screenshot file pending.

## Reproduce
Run Scripts/validate_dataset.py using the original supplied CSV. The group counts, rates, and Pearson coefficient are in Testing/Source_Validation.json. For each group, apply the requested report filter and compare the Power BI result to the independent calculation. All percentages are shown to two decimals; do not round before calculating.
