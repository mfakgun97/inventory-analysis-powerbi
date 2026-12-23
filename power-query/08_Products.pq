// REPORT TABLE: the product list.
let
    Source = fnLoadCsv("products.csv"),
    CleanText = Table.TransformColumns(
        Source,
        {
            {"product_name", fnCleanText, type nullable text},
            {"category", fnCleanText, type nullable text}
        }
    ),
    // "en-US" matters: on a Dutch computer, 34.95 could be read as 3495
    SetTypes = Table.TransformColumnTypes(
        CleanText, {{"product_id", Int64.Type}, {"unit_price", Currency.Type}}, "en-US"
    ),
    FriendlyNames = Table.RenameColumns(
        SetTypes,
        {{"product_name", "Product"}, {"category", "Category"}, {"unit_price", "Unit Price"}}
    )
in
    FriendlyNames
