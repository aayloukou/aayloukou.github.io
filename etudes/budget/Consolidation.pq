let
 F = Table.SelectRows(Folder.Files(Dossier),each Text.Lower([Extension])=".csv"),
 T = Table.Combine(List.Transform(F[Content],each Table.PromoteHeaders(Csv.Document(_,[Delimiter=",",Encoding=65001])))),
 A = Table.TransformColumnTypes(T,{{"Mois",Int64.Type},{"Point",Int64.Type},{"Zone",type text},{"Budget",Int64.Type},{"Ventes",Int64.Type},{"Coûts",Int64.Type}}),
 B = if Table.RowCount(A)<>240 or Table.RowCount(Table.Distinct(A,{"Point","Mois"}))<>240 or List.Contains(List.Combine(Table.ToColumns(A)),null) then error "Contrôler les lignes" else A,
 C = Table.AddColumn(B,"Marge",each [Ventes]-[Coûts]),
 R = Table.AddColumn(C,"Écart",each [Ventes]-[Budget])
in R