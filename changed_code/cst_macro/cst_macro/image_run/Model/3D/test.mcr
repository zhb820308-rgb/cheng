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


	For i = 1 To 100
		'delte all results before restarting
		DeleteResults

		'delete component for next round simulation
		Component.Delete "component2"

		' draw bricks
		Dim unit_size As Double
		Dim shiftx As Double
		Dim shifty As Double
		Dim index As Integer
		Dim j As Integer


		shiftx = 0
		shifty = 0

		'load geometry from .txt file
		Dim FSO As Object, MyFile As Object
		Dim filename As String, arr As Variant

		filename = geo_path & Cstr(i) & ".txt" ' change this to your text file full name
		Set FSO = CreateObject("Scripting.FileSystemObject")
		Set MyFile = FSO.OpenTextFile(filename, 1)
		arr = Split(MyFile.ReadAll, vbNewLine)

		'draw brick
		index = 0
		For j=0 To 64*64 - 1

			If arr(j) = "1" Then
				shiftx = (j Mod 64) * 2000/64 - 1000
				shifty = ((j - (seng Mod 64)) / 64) * 2000/64 - 1000
				draw_pixel(index+1, shiftx, shifty)
				index = index + 1
			End If

		Next j


		'merge all pixels
		Dim k As Integer
		For k=1 To index

			Solid.Add "component2:solid1", "component2:solid" & Cstr(k)

		Next k

		'run one Round of simulation
		run_simulation()
		'export data As txt file
		export_data("Sxx", save_path & Cstr(i) & "_Sxx.txt")
		export_data("Sxy", save_path & Cstr(i) & "_Sxy.txt")
		export_data("Syx", save_path & Cstr(i) & "_Syx.txt")
		export_data("Syy", save_path & Cstr(i) & "_Syy.txt")

	Next i


End Sub






Function draw_pixel(index As Integer, shiftx As Double, shifty As Double)

Dim unit_size As Double
unit_size = 2000/64

With Brick
     .Reset
     .Name "solid" & CStr(index)
     .Component "component2"
     .Material "drude_gold"
     .Xrange shiftx, shiftx + unit_size
     .Yrange -shifty, -(shifty + unit_size)
     .Zrange "0", "50"
     .Create
End With



End Function



Function run_simulation()

Mesh.SetCreator "High Frequency"

With FDSolver
     .Reset
     .SetMethod "Tetrahedral", "General purpose"
     .OrderTet "Second"
     .OrderSrf "First"
     .Stimulation "Zmax", "All"
     .ResetExcitationList
     .AutoNormImpedance "False"
     .NormingImpedance "50"
     .ModesOnly "False"
     .ConsiderPortLossesTet "True"
     .SetShieldAllPorts "False"
     .AccuracyHex "1e-6"
     .AccuracyTet "1e-4"
     .AccuracySrf "1e-3"
     .LimitIterations "False"
     .MaxIterations "0"
     .SetCalculateExcitationsInParallel "True", "False", ""
     .StoreAllResults "False"
     .StoreResultsInCache "False"
     .UseHelmholtzEquation "True"
     .LowFrequencyStabilization "True"
     .Type "Auto"
     .MeshAdaptionHex "False"
     .MeshAdaptionTet "False"
     .AcceleratedRestart "True"
     .FreqDistAdaptMode "Distributed"
     .NewIterativeSolver "True"
     .TDCompatibleMaterials "False"
     .ExtrudeOpenBC "True"
     .SetOpenBCTypeHex "Default"
     .SetOpenBCTypeTet "Default"
     .AddMonitorSamples "False"
     .CalcStatBField "False"
     .CalcPowerLoss "True"
     .CalcPowerLossPerComponent "False"
     .StoreSolutionCoefficients "True"
     .UseDoublePrecision "False"
     .UseDoublePrecision_ML "True"
     .MixedOrderSrf "False"
     .MixedOrderTet "False"
     .PreconditionerAccuracyIntEq "0.15"
     .MLFMMAccuracy "Default"
     .MinMLFMMBoxSize "0.20"
     .UseCFIEForCPECIntEq "true"
     .UseFastRCSSweepIntEq "true"
     .UseSensitivityAnalysis "False"
     .SweepErrorThreshold "True", "0.01"
     .SweepErrorChecks "2"
     .SweepMinimumSamples "3"
     .SweepConsiderAll "True"
     .SweepConsiderReset
     .SetNumberOfResultDataSamples "241"
     .SweepWeightEvanescent "1.0"
     .AccuracyROM "1e-4"
     .AddSampleInterval "40", "100", "61", "Equidistant", "True"
     .AddInactiveSampleInterval "", "", "", "Automatic", "False"
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "48"
End With

With IESolver
     .Reset
     .UseFastFrequencySweep "True"
     .UseIEGroundPlane "False"
     .SetRealGroundMaterialName ""
     .PreconditionerType "Auto"
End With

With IESolver
     .SetFMMFFCalcStopLevel "0"
     .SetFMMFFCalcNumInterpPoints "6"
     .UseFMMFarfieldCalc "True"
     .SetCFIEAlpha "0.500000"
     .LowFrequencyStabilization "False"
     .LowFrequencyStabilizationML "True"
     .Multilayer "False"
     .SetiMoMACC_I "0.0001"
     .SetiMoMACC_M "0.0001"
     .DeembedExternalPorts "True"
     .SetOpenBC_XY "True"
     .OldRCSSweepDefintion "False"
     .SetAccuracySetting "Custom"
     .CalculateSParaforFieldsources "True"
End With


With FDSolver
	.Start
End With

End Function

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
abs_out.Save(saved_name)
'clear data
o.Clear

End Function
