// REPORT TABLE: one row per day, for full years. The report's time charts use it.
let
    FirstDate = List.Min(Inventory[order_date]),
    LastDate = List.Max(Inventory[order_date]),
    StartDate = #date(Date.Year(FirstDate), 1, 1),
    EndDate = #date(Date.Year(LastDate), 12, 31),
    AllDays = List.Dates(StartDate, Duration.Days(EndDate - StartDate) + 1, #duration(1, 0, 0, 0)),
    ToTable = Table.FromColumns({AllDays}, type table [Date = date]),
    AddYear = Table.AddColumn(ToTable, "Year", each Date.Year([Date]), Int64.Type),
    AddMonth = Table.AddColumn(AddYear, "Month", each Date.StartOfMonth([Date]), type date),
    AddWeekday = Table.AddColumn(AddMonth, "Weekday", each Date.DayOfWeekName([Date], "en-US"), type text)
in
    AddWeekday
