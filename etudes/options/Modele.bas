Attribute VB_Name = "Modele"
Option Explicit
Function Arbre(ByVal n As Long, ByVal b As Long) As Double
 Dim p As Worksheet, v() As Double, i As Long, j As Long
 Dim dt As Double, u As Double, q As Double, r As Double, s As Double, k As Double
 Set p = ThisWorkbook.Sheets("Pilotage")
 s = p.Range("B3"): k = p.Range("B4"): r = p.Range("B5")
 dt = p.Range("B7") / n
 u = Exp(p.Range("B6") * Sqr(dt * b))
 q = (Exp(r * dt / b) - u ^ (-1 / b)) / (u ^ (1 / b) - u ^ (-1 / b))
 If q < 0 Or q > 1 Then Err.Raise 5
 ReDim v(0 To n * b)
 For i = 0 To n * b
  v(i) = Application.Max(0, s * u ^ (2 * i / b - n) - k)
 Next i
 For j = n - 1 To 0 Step -1
  For i = 0 To j * b
   If b = 1 Then
    v(i) = Exp(-r * dt) * ((1 - q) * v(i) + q * v(i + 1))
   Else
    v(i) = Exp(-r * dt) * ((1 - q) ^ 2 * v(i) + 2 * q * (1 - q) * v(i + 1) + q ^ 2 * v(i + 2))
   End If
  Next i
 Next j
 Arbre = v(0)
End Function
Sub ActualiserPrix()
 Dim i As Long
 Application.Calculate
 With ThisWorkbook.Sheets("Donnees")
  For i = 2 To 7
   .Cells(i, 2) = Arbre(.Cells(i, 1), 1)
   .Cells(i, 3) = Arbre(.Cells(i, 1), 2)
   .Cells(i, 4) = ThisWorkbook.Sheets("Pilotage").Range("B10").Value
  Next i
 End With
End Sub
