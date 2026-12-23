let
    Source = Sql.Database("localhost", "InventoryDemo"),
    RawTable = Source{[Schema = "dbo", Item = "inventory_raw"]}[Data]
in
    RawTable
