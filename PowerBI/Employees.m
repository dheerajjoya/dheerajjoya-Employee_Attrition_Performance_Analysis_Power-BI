// Paste into Advanced Editor for the Employees query.
// First create a Text parameter named DatasetPath pointing to HR_Employee_Attrition.csv.
let
    Source = Csv.Document(File.Contents(DatasetPath), [Delimiter=",", Columns=35, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    TextColumns = {"Attrition","BusinessTravel","Department","EducationField","Gender","JobRole","MaritalStatus","Over18","OverTime"},
    NumericColumns = List.Difference(Table.ColumnNames(Headers), TextColumns),
    Types = Table.TransformColumnTypes(Headers, List.Transform(TextColumns, each {_, type text}) & List.Transform(NumericColumns, each {_, Int64.Type}), "en-US"),
    Cleaned = Table.TransformColumns(Types, List.Transform(TextColumns, each {_, (v) => if v = null then null else Text.Trim(Text.Clean(v)), type text})),
    // Do not silently delete duplicate records or invalid attrition values.
    RequiredKeys = Table.SelectRows(Cleaned, each [EmployeeNumber] = null or [EmployeeNumber] <= 0 or not List.Contains({"Yes","No"},[Attrition])),
    Validated = if Table.RowCount(RequiredKeys) > 0 or Table.RowCount(Table.Distinct(Cleaned,{"EmployeeNumber"})) <> Table.RowCount(Cleaned)
                then error "Missing/invalid employee key, duplicate employee key, or unexpected Attrition label. Investigate the source."
                else Cleaned,
    // Remove the three known constants only if they are still constant.
    CheckConstants = if List.Count(List.Distinct(Validated[EmployeeCount])) = 1 and List.Count(List.Distinct(Validated[Over18])) = 1 and List.Count(List.Distinct(Validated[StandardHours])) = 1
                     then Validated else error "Source constants changed; review before removing columns.",
    RemovedConstants = Table.RemoveColumns(CheckConstants,{"EmployeeCount","Over18","StandardHours"}),
    AgeSort = Table.AddColumn(RemovedConstants,"Age Group Sort", each if [Age]=null or [Age]<18 or [Age]>120 then 99 else if [Age]<=25 then 1 else if [Age]<=35 then 2 else if [Age]<=45 then 3 else if [Age]<=55 then 4 else 5, Int64.Type),
    AgeGroup = Table.AddColumn(AgeSort,"Age Group", each if [Age Group Sort]=1 then "18-25" else if [Age Group Sort]=2 then "26-35" else if [Age Group Sort]=3 then "36-45" else if [Age Group Sort]=4 then "46-55" else if [Age Group Sort]=5 then "56+" else "Unknown/Invalid", type text),
    TenureSort = Table.AddColumn(AgeGroup,"Tenure Group Sort", each if [YearsAtCompany]=null or [YearsAtCompany]<0 or ([TotalWorkingYears]<>null and [YearsAtCompany]>[TotalWorkingYears]) then 99 else if [YearsAtCompany]<=1 then 1 else if [YearsAtCompany]<=5 then 2 else if [YearsAtCompany]<=10 then 3 else 4, Int64.Type),
    TenureGroup = Table.AddColumn(TenureSort,"Tenure Group", each if [Tenure Group Sort]=1 then "0-1" else if [Tenure Group Sort]=2 then "2-5" else if [Tenure Group Sort]=3 then "6-10" else if [Tenure Group Sort]=4 then "11+" else "Unknown/Invalid", type text)
in
    TenureGroup
