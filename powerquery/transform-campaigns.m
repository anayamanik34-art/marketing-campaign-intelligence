let
    Source = Csv.Document(
        File.Contents("campaigns.csv"),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(
        Headers,
        {
            {"Date", type date},
            {"Campaign", type text},
            {"Channel", type text},
            {"Audience", type text},
            {"Impressions", Int64.Type},
            {"Clicks", Int64.Type},
            {"Conversions", Int64.Type},
            {"Spend", Currency.Type},
            {"Revenue", Currency.Type}
        }
    ),
    CleanText = Table.TransformColumns(
        Typed,
        {
            {"Campaign", each Text.Trim(_), type text},
            {"Channel", each Text.Proper(Text.Trim(_)), type text},
            {"Audience", each Text.Proper(Text.Trim(_)), type text}
        }
    ),
    AddCTR = Table.AddColumn(
        CleanText,
        "CTR",
        each if [Impressions] = null or [Impressions] = 0 then null else [Clicks] / [Impressions],
        Percentage.Type
    ),
    AddCPC = Table.AddColumn(
        AddCTR,
        "CPC",
        each if [Clicks] = null or [Clicks] = 0 then null else [Spend] / [Clicks],
        Currency.Type
    ),
    AddCPA = Table.AddColumn(
        AddCPC,
        "CPA",
        each if [Conversions] = null or [Conversions] = 0 then null else [Spend] / [Conversions],
        Currency.Type
    ),
    AddROAS = Table.AddColumn(
        AddCPA,
        "ROAS",
        each if [Spend] = null or [Spend] = 0 then null else [Revenue] / [Spend],
        type number
    )
in
    AddROAS
