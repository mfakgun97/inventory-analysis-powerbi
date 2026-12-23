// STAGING: the raw rows, exactly as they came in.
// To use a database, replace this query with one from the "sources" folder.
let
    Source = fnLoadCsv("inventory_raw.csv")
in
    Source
