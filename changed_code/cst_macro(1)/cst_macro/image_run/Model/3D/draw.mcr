' draw

Sub Main ()

Dim unit_size As Double
Dim shiftx As Double
Dim shifty As Double
Dim index As Integer
Dim i As Integer


 shiftx = 0
 shifty = 0

 'load geometry from .txt file
 Dim FSO As Object, MyFile As Object
 Dim FileName As String, arr As Variant

 FileName = "E:\new research\CST_simulation\image_simulation\geometry.txt" ' change this to your text file full name
 Set FSO = CreateObject("Scripting.FileSystemObject")
 Set MyFile = FSO.OpenTextFile(FileName, 1)
 arr = Split(MyFile.ReadAll, vbNewLine)

 'draw brick
 index = 1
 For i=0 To 64*64 - 1

 	If arr(i) = "1" Then
		shiftx = (i Mod 64) * 2000/64
		shifty = ((i - (i Mod 64)) / 64) * 2000/64
		draw_pixel(index, shiftx, shifty)
		index = index + 1
		'ReportInformationToWindow(shiftx)
	End If

 Next i


End Sub



Function draw_pixel(index As Integer, shiftx As Double, shifty As Double)

Dim unit_size As Double
unit_size = 2000/64

With Brick
     .Reset
     .Name "solid" & CStr(index)
     .Component "component2"
     .Material "mwgold"
     .Xrange shiftx, shiftx + unit_size
     .Yrange -shifty, -(shifty + unit_size)
     .Zrange "0", "50"
     .Create
End With



End Function

