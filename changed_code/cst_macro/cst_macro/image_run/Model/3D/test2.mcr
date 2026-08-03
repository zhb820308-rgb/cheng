' VBA script

Sub Main ()
	Dim path As String
	Dim l1 As Double
	Dim l2 As Double
	Dim w1 As Double
	Dim w2 As Double
	Dim local_angle As Double
	Dim global_angle As Double



	geo_path = "E:\za\Course\python_interface\cst_macro\"
	save_path = "E:\za\Course\python_interface\cst_macro\results"

	'export data As txt file
	'export_data("Sxx", save_path & Cstr(i) & "_Sxx.txt")
	'export_data("Sxy", save_path & Cstr(i) & "_Sxy.txt")
	'export_data("Syx", save_path & Cstr(i) & "_Syx.txt")
	'export_data("Syy", save_path & Cstr(i) & "_Syy.txt")

	filename = Resulttree.GetFileFromTreeItem("1D Results\S-Parameters\SZmax(1),Zmax(1)")

	Dim o As Object
	Set o = Result1DComplex(filename) 'load complex-valued S parameter
	Dim abs_out As Object
	Set abs_out = o.Magnitude()
	abs_out.Save("E:\za\ss.txt")

End Sub



Function export_data(datatype As String, saved_name As String)

Dim filename As String

Select Case datatype
	Case "Sxx"
       filename = Resulttree.GetFileFromTreeItem("1D Results\S-Parameters\SZmax(1),Zmax(1)")
	Case "Sxy"
       filename = Resulttree.GetFileFromTreeItem("1D Results\S-Parameters\SZmax(1),Zmax(2)")
	Case "Syx"
       filename = Resulttree.GetFileFromTreeItem("1D Results\S-Parameters\SZmax(2),Zmax(1)")
    Case "Syy"
       filename = Resulttree.GetFileFromTreeItem("1D Results\S-Parameters\SZmax(2),Zmax(2)")
	Case Else
       ReportInformationToWindow("han! Result does not exist.")
End Select



Dim o As Object
Set o = Result1DComplex(filename) 'load complex-valued S parameter
Dim abs_out As Object
Set abs_out = o.Magnitude()
abs_out.Save("^ss.txt")
'clear data
o.Clear

End Function
