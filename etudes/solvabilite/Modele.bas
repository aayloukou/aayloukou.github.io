Attribute VB_Name = "Modele"
Option Explicit
Sub TesterChocs()
 Dim p As Worksheet, a As Worksheet, i As Long, ancien As Double
 Set p = ThisWorkbook.Sheets("Pilotage")
 Set a = ThisWorkbook.Sheets("Analyse")
 ancien = p.Range("B4").Value
 On Error GoTo Fin
 a.Range("E1").Value = "Baisse en pb"
 a.Range("F1").Value = "Couverture"
 For i = 0 To 8
  p.Range("B4").Value = i / 400
  Application.Calculate
  a.Cells(i + 2, 5) = i * 25
  a.Cells(i + 2, 6) = p.Range("B15").Value
 Next i
 a.Range("F2:F10").NumberFormat = "0.0%"
Fin:
 p.Range("B4") = ancien
 Application.Calculate
 If Err.Number <> 0 Then MsgBox Err.Description
End Sub
