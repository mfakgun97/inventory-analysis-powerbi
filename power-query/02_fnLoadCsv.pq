// CUSTOM FUNCTION: open one CSV file and use the first row as column names.
// All columns stay text here. Types are set later, on purpose.
(FileName as text) as table =>
let
    Source = Csv.Document(
        File.Contents(DataFolder & FileName),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = false])
in
    Headers
