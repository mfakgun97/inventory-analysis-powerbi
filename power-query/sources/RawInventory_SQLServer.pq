// Use this instead of 04_RawInventory to read from SQL Server.
// Change "localhost" to your server name. All later steps stay the same.
let
    Source = Sql.Database("localhost", "InventoryDemo"),
    RawTable = Source{[Schema = "dbo", Item = "inventory_raw"]}[Data]
in
    RawTable
