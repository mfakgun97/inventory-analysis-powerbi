(Value as nullable text) as nullable text =>
let
    Cleaned = if Value = null then null else Text.Trim(Text.Clean(Value)),
    Result = if Cleaned = "" then null else Cleaned
in
    Result
