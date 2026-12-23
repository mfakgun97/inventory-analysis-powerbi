// REPORT TABLE: the rows we left out, with the reason.
let
    Source = InventoryChecked,
    BadRows = Table.SelectRows(Source, each [issue] <> null),
    KeepColumns = Table.SelectColumns(BadRows, {"order_id", "order_date", "fixed_product_id", "issue"}),
    FriendlyNames = Table.RenameColumns(
        KeepColumns,
        {
            {"order_id", "Order ID"}, {"order_date", "Order Date"},
            {"fixed_product_id", "Product ID"}, {"issue", "Issue"}
        }
    )
in
    FriendlyNames
