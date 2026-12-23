// REPORT TABLE: only the good rows, one row per order.
let
    Source = InventoryChecked,
    GoodRows = Table.SelectRows(Source, each [issue] = null),
    KeepColumns = Table.SelectColumns(
        GoodRows, {"order_id", "order_date", "fixed_product_id", "availability", "demand"}
    ),
    RenameId = Table.RenameColumns(KeepColumns, {{"fixed_product_id", "product_id"}}),
    AddShort = Table.AddColumn(
        RenameId, "units_short", each List.Max({[demand] - [availability], 0}), Int64.Type
    ),
    AddSurplus = Table.AddColumn(
        AddShort, "units_surplus", each List.Max({[availability] - [demand], 0}), Int64.Type
    )
in
    AddSurplus
