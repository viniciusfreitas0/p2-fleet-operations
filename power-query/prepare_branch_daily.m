// Synthetic example. The source is a provided sample table, not a live branch file.
let
    Source = SyntheticBranchDaily,
    Required = {"SyntheticBranchKey", "WorkDate", "ReasonKey", "InternalCount", "ExternalCount"},
    Missing = List.Difference(Required, Table.ColumnNames(Source)),
    Checked = if List.Count(Missing) > 0 then
        error "Synthetic branch daily input is missing required fields."
    else
        Source,
    Typed = Table.TransformColumnTypes(Checked, {
        {"SyntheticBranchKey", type text},
        {"WorkDate", type date},
        {"ReasonKey", type text},
        {"InternalCount", Int64.Type},
        {"ExternalCount", Int64.Type},
        {"BusinessDayFlag", type logical}
    }, "en-US"),
    NonNegative = Table.SelectRows(Typed, each [InternalCount] >= 0 and [ExternalCount] >= 0),
    BusinessDaysOnly = Table.SelectRows(NonNegative, each [BusinessDayFlag] = true)
in
    BusinessDaysOnly
