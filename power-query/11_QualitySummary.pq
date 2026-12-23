// REPORT TABLE: counts the rows at each step, so nothing disappears silently.
let
    CountIssue = (IssueName as text) as number =>
        Table.RowCount(Table.SelectRows(InventoryChecked, each [issue] = IssueName)),
    RawRows = Table.RowCount(RawInventory),
    CheckedRows = Table.RowCount(InventoryChecked),
    Summary = #table(
        type table [Step = Int64.Type, Check = text, Rows = Int64.Type, Action = text],
        {
            {1, "Raw rows", RawRows, "Loaded"},
            {2, "Duplicate rows", RawRows - CheckedRows, "Removed"},
            {3, "Missing product ID", CountIssue("Missing product ID"), "Removed"},
            {4, "Invalid date", CountIssue("Invalid date"), "Removed"},
            {5, "Invalid demand", CountIssue("Invalid demand"), "Removed"},
            {6, "Invalid availability", CountIssue("Invalid availability"), "Removed"},
            {7, "Old product ID", Table.RowCount(
                Table.SelectRows(InventoryChecked, each [new_product_id] <> null)), "Corrected"},
            {8, "Clean rows", Table.RowCount(Inventory), "Used in report"}
        }
    )
in
    Summary
