// Fetches one BDL variable for all voivodeships, 2018-2025
// Usage: fnBDL("1243") = visitors, "1241" = museums, "72305" = population

let
    Source = (zmienna as text) as table =>
let
    Lata = Text.Combine(List.Transform({2018..2025}, each "&year=" & Text.From(_))),
    Adres = "https://bdl.stat.gov.pl/api/v1/data/by-variable/" & zmienna
            & "?format=json&lang=pl&unit-level=2&page-size=100" & Lata,
    Zrodlo = Json.Document(Web.Contents(Adres)),
    Tabela = Table.FromList(Zrodlo[results], Splitter.SplitByNothing(), {"rekord"}),
    R1 = Table.ExpandRecordColumn(Tabela, "rekord", {"id", "name", "values"}, {"id_jednostki", "wojewodztwo", "values"}),
    R2 = Table.ExpandListColumn(R1, "values"),
    R3 = Table.ExpandRecordColumn(R2, "values", {"year", "val"}, {"rok", "wartosc"}),
    Typy = Table.TransformColumnTypes(R3, {{"id_jednostki", type text}, {"wojewodztwo", type text}, {"rok", Int64.Type}, {"wartosc", type number}})
in
    Typy
in
    Source
