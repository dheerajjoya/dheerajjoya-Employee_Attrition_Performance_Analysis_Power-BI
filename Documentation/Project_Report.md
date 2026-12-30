# Project overview and milestone tracker
## Problem statement
HR stakeholders need a clear view of the workforce in the dataset and how observed departures vary between groups. The model describes patterns only; it cannot establish causes or predict individual outcomes. The audience is the learner, mentor and a hypothetical HR reader.

## Requirements traceability
| Requirement | Artifact | Current evidence |
|---|---|---|
| FR-01 acquisition | Dataset/README, Data_Dictionary, Source_Validation | Source audit passed |
| FR-02 cleaning | Data_Cleaning, Employees.m | Power Query executed; 1,470 x 36, no errors |
| FR-03 model | Data_Modeling | One Employees table verified in Desktop |
| FR-04 DAX | DAX_Measures, Measures.dax | 15 measures verified against independent expected results |
| FR-05 Overview | Dashboard_Design | Overview verified live in Desktop |
| FR-06 Demographics | Dashboard_Design | Required charts verified live |
| FR-07 Performance | Dashboard_Design | Verified employee-level scatter and rating distribution |
| FR-08 interaction | Interactivity | Sales/Overtime sync and chart cross-filter verified |
| FR-09 stories | Project_Insights | Five CSV-supported observations; figures reconciled with live report |
| FR-10 tests | Testing | PBI-01–29 passed; PBI-30 evidence partial |
| FR-11 final files | Reports, Presentation, Submission_Checklist | Verified Phase3 PBIX; final PDF/PPTX generated; screenshots pending |

## 45-hour, four-week plan
| Phase | Planned effort | Planned date | Actual evidence/date | Status |
|---|---:|---|---|---|
| 1 Acquire and clean | 8 h | Week 1 | Source audit and Desktop cleaning 29 Dec | Passed |
| 2 Model and DAX | 10 h | Week 2 | 15 measures and 36-column model verified 29 Dec | Passed |
| 3 Visualize | 15 h | Week 3 | 35 visuals rendered and checked 29 Dec | Passed with evidence gap |
| 4 Test, document, present | 12 h | Week 4 | Five insights, final PDF/PPTX and checklist | Evidence files pending |
| Total | 45 h | Align with mentor | Actual learner hours [TO BE CONFIRMED] | Ongoing |

## Checkpoint gates
**Gate 1** Source verified; then import, execute cleaning, confirm 1,470 rows / 36 modeled fields with zero errors and unique keys. Capture data profile & Applied Steps.
**Gate 2** Confirm one Employees table and KPI values in a temporary validation table; Sales filter matches independent checks.
**Gate 3** Build the three pages and execute visual interaction tests. Capture actual visuals.
**Gate 4** Save, reopen, refresh, retest and confirm report outputs; update PDF/PPTX and submission archive. Do not advance actual Desktop status before its prior gate passes.

## Scope and revision log
29 Dec: identified supplied IBM dataset; rejected screenshots' 90-person and 5–10 rating figures as mismatched examples. Preserved original PRD, adopted the explicit uppercase folder structure from learner's message with additional supporting Markdown files. No fabricated termination reasons or calendar dates. Optional navigation and department detail are secondary to the three required pages. Official due date and mentor-specific instructions pending.

29 Dec Phase 2: editable PBIP and 15 DAX measures authored, with three page shells and five validation KPI cards; learner authorised proceeding before Phase 1 Desktop confirmation. Both Desktop gates remain not run.

29 Dec update: PBI-01 through PBI-17 recorded PASS after income-display retest; verified Phase 2 PBIX exists. PBI-17 screenshot missing. Authored Phase 3 candidate with 35 visuals and added Phase3_Test_Plan.md. Prepared five source-derived insights, a five-page report draft and ten-slide presentation draft. Final report and GitHub publication are gated on actual Phase 3 verification.
