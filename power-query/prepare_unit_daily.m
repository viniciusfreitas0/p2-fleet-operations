// Synthetic example. The source is a provided sample table, not a live unit file.
let
    Source = SyntheticUnitDaily,
    Required = {"SyntheticUnitKey", "WorkDate", "OperationKey", "OwnTeamCount", "PartnerCount"},
    Missing = List.Difference(Required, Table.ColumnNames(Source)),
    Checked = if List.Count(Missing) > 0 then
        error "Synthetic unit daily input is missing required fields."
    else
        Source,
    Typed = Table.TransformColumnTypes(Checked, {
        {"SyntheticUnitKey", type text},
        {"WorkDate", type date},
        {"OperationKey", type text},
        {"OwnTeamCount", Int64.Type},
        {"PartnerCount", Int64.Type},
        {"BusinessDayFlag", type logical}
    }, "en-US"),
    NonNegative = Table.SelectRows(Typed, each [OwnTeamCount] >= 0 and [PartnerCount] >= 0),
    BusinessDaysOnly = Table.SelectRows(NonNegative, each [BusinessDayFlag] = true)
in
    BusinessDaysOnly
