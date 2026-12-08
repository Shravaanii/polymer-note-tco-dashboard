// Paper to Polymer: RBI Rs 10 / Rs 20 Note Pilot: Power Query (M) for each table in the Power BI report
// File paths are shown as C:\path\to\...; point them at your own copy of the files.

// ===== Assumptions =====
let
    Source = Excel.Workbook(File.Contents("C:\path\to\Polymer_Note_PowerBI_Data_FINAL.xlsx"), null, true),
    Assumptions_Sheet = Source{[Item="Assumptions",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Assumptions_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"parameter", type text}, {"value", type number}, {"status", type text}, {"unit", type text}, {"source", type text}})
in
    #"Changed Type"

// ===== ReplacementCosts =====
let
    Source = Excel.Workbook(File.Contents("C:\path\to\Polymer_Note_PowerBI_Data_FINAL.xlsx"), null, true),
    ReplacementCosts_Sheet = Source{[Item="ReplacementCosts",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(ReplacementCosts_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"fiscal_year", type text}, {"total_replacement_cost_rs_crore", Int64.Type}, {"soiled_pieces_disposed_billion", type number}, {"scope", type text}, {"source", type text}})
in
    #"Changed Type"

// ===== SensitivityGrid =====
let
    Source = Excel.Workbook(File.Contents("C:\path\to\Polymer_Note_PowerBI_Data_FINAL.xlsx"), null, true),
    SensitivityGrid_Sheet = Source{[Item="SensitivityGrid",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(SensitivityGrid_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"cost_premium_pct", Int64.Type}, {"lifespan_multiplier", type number}, {"savings_pct", type number}, {"polymer_wins", type logical}})
in
    #"Changed Type"

// ===== LifespanScenarios =====
let
    Source = Excel.Workbook(File.Contents("C:\path\to\Polymer_Note_PowerBI_Data_FINAL.xlsx"), null, true),
    LifespanScenarios_Sheet = Source{[Item="LifespanScenarios",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(LifespanScenarios_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Multiplier", type number}})
in
    #"Changed Type"

// ===== Circulation =====
let
    Source = Excel.Workbook(File.Contents("C:\path\to\Polymer_Note_PowerBI_Data_FINAL.xlsx"), null, true),
    Circulation_Sheet = Source{[Item="Circulation",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Circulation_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"fiscal_year", type text}, {"category", type text}, {"denomination", type text}, {"value_rs_crore", Int64.Type}, {"is_pilot_denomination", type text}, {"units", type text}, {"source", type text}, {"active_circulation", type text}}),
    #"Filtered Rows" = Table.SelectRows(#"Changed Type", each ([denomination] <> "2000 Rupee")),
    #"Added Custom" = Table.AddColumn(#"Filtered Rows", "DenomSortOrder", each if [denomination] = "2 and 5 Rupee" then 1
else if [denomination] = "10 Rupee" then 2
else if [denomination] = "20 Rupee" then 3
else if [denomination] = "50 Rupee" then 4
else if [denomination] = "100 Rupee" then 5
else if [denomination] = "200 Rupee" then 6
else if [denomination] = "500 Rupee" then 7
else 99),
    #"Replaced Value" = Table.ReplaceValue(#"Added Custom","Rupee","",Replacer.ReplaceText,{"denomination"}),
    #"Added Custom1" = Table.AddColumn(#"Replaced Value", "Denomination Display", each if Text.Contains([denomination], "2 and 5") then
    "₹2 and ₹5"
else
    "₹" & Text.Trim([denomination]))
in
    #"Added Custom1"

// ===== SensitivityFactors =====
let
    Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i45WciktSkzKzMksqVTILc0pySzIyUwtUorViVZyzi8uUSgoSs3NLM1Vio0FAA==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Factor = _t]),
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"Factor", type text}})
in
    #"Changed Type"

// ===== Table =====
let
    Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i44FAA==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Scenarios = _t, Premium = _t, Lifespan = _t, Order = _t]),
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"Scenarios", type text}, {"Premium", type text}, {"Lifespan", type text}, {"Order", type text}})
in
    #"Changed Type"

// ===== Scenarios =====
let
    Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i45WCkgtLs7MzSwuyUxW0lEyMwAShnqmIFIpVidaySmxOBXIMQGJGOmZgymwhH9BCUKbMUibCYihFBsLAA==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Scenario = _t, Premium = _t, Lifespan = _t, Order = _t]),
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"Scenario", type text}, {"Premium", Int64.Type}, {"Lifespan", type number}, {"Order", Int64.Type}})
in
    #"Changed Type"

// ===== DenominationSort =====
let
    Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i45WMlJIzEtRMFUIKi1ITVXSUTJUitWJVjI0gAsYgQWMEALGYAFThIAJVAtCxBSqByFiBtWEEDFXio0FAA==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [denomination = _t, SortOrder = _t]),
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"denomination", type text}, {"SortOrder", Int64.Type}})
in
    #"Changed Type"

