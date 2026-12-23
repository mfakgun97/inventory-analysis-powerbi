// STAGING: clean every row and write down what is wrong with it.
let
    Source = RawInventory,

    // 1. Remove rows that were entered twice
    NoDuplicates = Table.Distinct(Source),

    // 2. Clean the text in every column with one function
    CleanText = Table.TransformColumns(
        NoDuplicates,
        List.Transform(Table.ColumnNames(NoDuplicates), (Name) => {Name, fnCleanText, type nullable text})
    ),

    // 3. Replace old product IDs, using a mapping table instead of typed-in numbers
    JoinMap = Table.NestedJoin(
        CleanText, {"product_id"}, ProductIdMap, {"old_product_id"}, "map", JoinKind.LeftOuter
    ),
    ExpandMap = Table.ExpandTableColumn(JoinMap, "map", {"new_product_id"}, {"new_product_id"}),
    FixProductId = Table.AddColumn(
        ExpandMap, "fixed_product_id",
        each if [new_product_id] <> null then [new_product_id] else [product_id],
        type nullable text
    ),

    // 4. Turn text into dates and numbers. If that fails, use null instead of an error
    ToDate = Table.TransformColumns(
        FixProductId,
        {{
            "order_date",
            each try Date.FromText(_, [Format = "dd-MM-yyyy", Culture = "en-GB"]) otherwise null,
            type nullable date
        }}
    ),
    ToNumbers = Table.TransformColumns(
        ToDate,
        List.Transform(
            {"order_id", "fixed_product_id", "availability", "demand"},
            (Name) => {Name, each try Int64.From(_, "en-US") otherwise null, Int64.Type}
        )
    ),

    // 5. Say what is wrong. null means the row is fine
    AddIssue = Table.AddColumn(
        ToNumbers, "issue",
        each
            if [fixed_product_id] = null then "Missing product ID"
            else if [order_date] = null then "Invalid date"
            else if [demand] = null or [demand] < 0 then "Invalid demand"
            else if [availability] = null or [availability] < 0 then "Invalid availability"
            else null,
        type nullable text
    )
in
    AddIssue
