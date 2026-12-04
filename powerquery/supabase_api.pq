let
    BaseUrl = "https://rdejwnfrzmvsvxxnevmr.supabase.co",

    GetPage = (Offset as number) =>
        Json.Document(
            Web.Contents(
                BaseUrl,
                [
                    RelativePath = "rest/v1/erp_sales",
                    Query = [
                        select = "*",
                        limit = "1000",
                        offset = Text.From(Offset),
                        order = "transaction_id.asc"
                    ],
                    Headers = [
                        apikey = "ENTER YOUR API KEY"
                    ]
                ]
            )
        ),

    Pages = List.Generate(
        () => [Offset = 0, Data = GetPage(0)],
        each List.Count([Data]) > 0,
        each [
            Offset = [Offset] + 1000,
            Data = GetPage([Offset] + 1000)
        ],
        each [Data]
    ),

    Combined = List.Combine(Pages),

    ConvertedToTable = Table.FromRecords(Combined),
    #"Changed Type" = Table.TransformColumnTypes(ConvertedToTable,{{"transaction_date", type date}, {"gross_amount", type number}, {"tax_collected", type number}, {"country", type text}, {"region", type text}})
in
    #"Changed Type"
