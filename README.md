# Employee Attrition and Performance Analysis

**Student Name:** Dheeraj Vinod Joya  
**TCS iON Industry Project · Microsoft Power BI**

An exploratory Power BI report using the fictional IBM HR sample. This is descriptive analysis, not actual TCS workforce data or an individual attrition prediction model.

## Results

| Metric | Value |
|---|---:|
| Total employee records | 1,470 |
| Recorded leavers | 237 |
| Recorded active employees | 1,233 |
| Attrition proportion | 16.12% |
| Average monthly income (source units) | 6,502.93 |

## Dashboard pages
- Overview: headline KPIs, department, overtime and tenure.
- Demographics: age band, gender and marital status.
- Performance: income and ordinal ratings, rating counts, satisfaction and tenure.

The three-page report contains 15 DAX measures. Four slicers (Department, Job Role, Age Group and Overtime) provide interactive filtering. The dataset contains only performance ratings 3 and 4.

## Open and refresh
1. Download or clone this repository and open **PowerBI/Employee_Attrition_Analysis.pbix** in Power BI Desktop.
2. In Home > Transform data > Edit parameters (or Manage Parameters in Power Query), set the text parameter DatasetPath to the full path of the downloaded Dataset/HR_Employee_Attrition.csv.
3. Close & Apply, then Refresh. With all slicers set to All, reconcile the five KPIs above.
4. See Documentation/Data_Cleaning.md, Data_Modeling.md, DAX_Measures.md and Dashboard_Design.md for implementation details.

## Files
| Folder | Contents |
|---|---|
| Dataset/ | Input CSV and source attribution |
| PowerBI/ | PBIX, Power Query M and DAX definitions |
| Documentation/ | Project methodology, model, calculations, design, insights and editable academic-style report |
| Reports/ | Five-page PDF summaries |
| Presentation/ | Editable PowerPoint |
| Screenshots/ | Recorded test screenshots |

The five-page academic-format PDF is [Final_Summary_Dheeraj_Vinod_Joya_Academic.pdf](Reports/Final_Summary_Dheeraj_Vinod_Joya_Academic.pdf). The matching editable Word report is [here](Documentation/Final_Summary_Dheeraj_Vinod_Joya_Academic.docx). The separate test-case/defect-log folder and stakeholder demo video are not included in this selected repository snapshot.

## Data attribution and licence
The dataset is the fictional IBM HR Analytics Employee Attrition & Performance sample, obtained from the learner's supplied file and verified byte-for-byte against [the Kaggle dataset](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset) on 30 December 2026. The Kaggle listing specifies the Open Database License and Database Contents License. See [Dataset/README.md](Dataset/README.md) for attribution and licence information.

The [reference project](https://github.com/Izhar-Tools/Employee-Attrition-Performance-Analysis) informed general design ideas only. Calculations, report visuals and test observations are based on the supplied dataset. No calendar date, income currency or departure reason is available; the attrition percentage is a snapshot proportion, not an annual turnover rate.
