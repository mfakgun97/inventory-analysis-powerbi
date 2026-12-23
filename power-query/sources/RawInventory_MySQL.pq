// Use this instead of 04_RawInventory to read from MySQL.
// Needs the MySQL Connector/NET on your computer. All later steps stay the same.
let
    Source = MySQL.Database("localhost", "inventory_demo", [ReturnSingleDatabase = true]),
    RawTable = Source{[Schema = "inventory_demo", Item = "inventory_raw"]}[Data]
in
    RawTable
