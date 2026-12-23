let
    Source = MySQL.Database("localhost", "inventory_demo", [ReturnSingleDatabase = true]),
    RawTable = Source{[Schema = "inventory_demo", Item = "inventory_raw"]}[Data]
in
    RawTable
