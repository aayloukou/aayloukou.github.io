Attribute VB_Name = "Modele"
Option Explicit
Sub PublierPDF()
 Dim p As Worksheet
 Set p = ThisWorkbook.Sheets("Pilotage")
 If ThisWorkbook.Path = "" Then Exit Sub
 ThisWorkbook.RefreshAll
 Application.Calculate
 If Abs(p.Range("B10").Value) > 0.01 Then MsgBox "Contrôle des marges en échec": Exit Sub
 With p.PageSetup
  .PrintArea = "$A$1:$J$19"
  .Orientation = xlLandscape
  .Zoom = False
  .FitToPagesWide = 1
  .FitToPagesTall = 1
 End With
 p.ExportAsFixedFormat Type:=xlTypePDF, Filename:=ThisWorkbook.Path & Application.PathSeparator & "Reporting-" & Format(Now,"yyyymmdd-hhnnss") & ".pdf"
End Sub
