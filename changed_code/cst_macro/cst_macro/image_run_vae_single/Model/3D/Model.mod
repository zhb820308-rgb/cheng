'# MWS Version: Version 2025.2 - Dec 16 2024 - ACIS 34.0.1 -

'# length = nm
'# frequency = THz
'# time = ns
'# frequency range: fmin = 40 fmax = 100


'@ use template: Antenna (Planar)

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
' Template for Antenna in Free Space
' ==================================
' (CSTxMWSxONLY)
' draw the bounding box
Plot.DrawBox True
' set units to mm, ghz
With Units 
     .Geometry "mm" 
     .Frequency "ghz" 
     .Time "ns" 
End With 
' set background material to vacuum
With Background 
     .Type "Normal" 
     .Epsilon "1.0" 
     .Mue "1.0" 
     .XminSpace "0.0" 
     .XmaxSpace "0.0" 
     .YminSpace "0.0" 
     .YmaxSpace "0.0" 
     .ZminSpace "0.0" 
     .ZmaxSpace "0.0" 
End With 
' set boundary conditions to open
With Boundary
     .Xmin "expanded open" 
     .Xmax "expanded open" 
     .Ymin "expanded open" 
     .Ymax "expanded open" 
     .Zmin "expanded open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
End With
' optimize mesh settings for planar structures
With Mesh 
     .MergeThinPECLayerFixpoints "True" 
     .RatioLimit "20" 
     .AutomeshRefineAtPecLines "True", "6"
     .FPBAAvoidNonRegUnite "True" 
     .ConsiderSpaceForLowerMeshLimit "False" 
     .MinimumStepNumber "5" 
End With 
' change mesh adaption scheme to energy 
' 		(planar structures tend to store high energy 
'     	 locally at edges rather than globally in volume)
MeshAdaption3D.SetAdaptionStrategy "Energy" 
' switch on FD-TET setting for accurate farfields
FDSolver.ExtrudeOpenBC "True"

'@ define units

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Units 
     .Geometry "nm" 
     .Frequency "THz" 
     .Time "ns" 
     .TemperatureUnit "Kelvin" 
     .Voltage "V" 
     .Current "A" 
     .Resistance "Ohm" 
     .Conductance "S" 
     .Capacitance "pF" 
     .Inductance "nH" 
End With

'@ define frequency range

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Solver.FrequencyRange "20", "160"

'@ define boundaries

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Boundary
     .Xmin "electric" 
     .Xmax "electric" 
     .Ymin "magnetic" 
     .Ymax "magnetic" 
     .Zmin "expanded open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
End With

'@ define material: mwgold

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Material 
     .Reset 
     .Name "mwgold"
     .FrqType "all" 
     .Type "Normal" 
     .Epsilon "1" 
     .Mue "1" 
     .Kappa "0" 
     .TanD "0.0" 
     .TanDFreq "0.0" 
     .TanDGiven "False" 
     .TanDModel "ConstTanD" 
     .KappaM "0" 
     .TanDM "0.0" 
     .TanDMFreq "0.0" 
     .TanDMGiven "False" 
     .TanDMModel "ConstTanD" 
     .DispModelEps "Drude"  
     .EpsInfinity "1.0" 
     .DispCoeff1Eps "6.28*2175e12" 
     .DispCoeff2Eps "6.5e12" 
     .DispModelMue "None" 
     .DispersiveFittingSchemeEps "General 1st" 
     .DispersiveFittingSchemeMue "General 1st" 
     .UseGeneralDispersionEps "False" 
     .UseGeneralDispersionMue "False" 
     .Rho "0" 
     .ThermalType "Normal" 
     .ThermalConductivity "0" 
     .HeatCapacity "0" 
     .MetabolicRate "0" 
     .BloodFlow "0" 
     .Colour "0", "1", "1" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ new component: component1

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Component.New "component1"

'@ define brick: component1:solid1

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Brick
     .Reset 
     .Name "solid1" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "0", "p" 
     .Yrange "0", "p" 
     .Zrange "0", "100" 
     .Create
End With

'@ define material colour: mwgold

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Material 
     .Name "mwgold" 
     .Colour "1", "1", "0" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .ChangeColour 
End With

'@ define material: SiO2

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Material 
     .Reset 
     .Name "SiO2"
     .FrqType "all" 
     .Type "Normal" 
     .Epsilon "3.9" 
     .Mue "1" 
     .Kappa "0" 
     .TanD "0.0" 
     .TanDFreq "0.0" 
     .TanDGiven "False" 
     .TanDModel "ConstTanD" 
     .KappaM "0" 
     .TanDM "0.0" 
     .TanDMFreq "0.0" 
     .TanDMGiven "False" 
     .TanDMModel "ConstTanD" 
     .DispModelEps "None" 
     .DispModelMue "None" 
     .DispersiveFittingSchemeEps "General 1st" 
     .DispersiveFittingSchemeMue "General 1st" 
     .UseGeneralDispersionEps "False" 
     .UseGeneralDispersionMue "False" 
     .Rho "0" 
     .ThermalType "Normal" 
     .ThermalConductivity "0" 
     .HeatCapacity "0" 
     .MetabolicRate "0" 
     .BloodFlow "0" 
     .Colour "0", "1", "1" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ define brick: component1:solid2

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Brick
     .Reset 
     .Name "solid2" 
     .Component "component1" 
     .Material "SiO2" 
     .Xrange "0", "p" 
     .Yrange "0", "p" 
     .Zrange "100", "100+600" 
     .Create
End With

'@ pick center point

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Pick.PickCenterpointFromId "component1:solid2", "1"

'@ align wcs with point

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
WCS.AlignWCSWithSelected "Point"

'@ define brick: component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-500", "500" 
     .Yrange "-100", "100" 
     .Zrange "0", "100" 
     .Create
End With

'@ transform: rotate component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Origin "CommonCenter" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "90" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Component "" 
     .Material "" 
     .RotateAdvanced 
End With

'@ boolean add shapes: component1:solid3, component1:solid3_1

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Solid 
     .Version 9
     .Add "component1:solid3", "component1:solid3_1" 
End With

'@ define port: 1

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Port 
     .Reset 
     .PortNumber "1" 
     .NumberOfModes "1" 
     .AdjustPolarization False 
     .PolarizationAngle "0.0" 
     .ReferencePlaneDistance "0" 
     .TextSize "50" 
     .Coordinates "Full" 
     .Orientation "zmax" 
     .PortOnBound "True" 
     .ClipPickedPortToBound "False" 
     .Xrange "0", "2000" 
     .Yrange "0", "2000" 
     .Zrange "1327.5", "1327.5" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Create 
End With

'@ define port: 2

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Port 
     .Reset 
     .PortNumber "2" 
     .NumberOfModes "1" 
     .AdjustPolarization False 
     .PolarizationAngle "0.0" 
     .ReferencePlaneDistance "0" 
     .TextSize "50" 
     .Coordinates "Full" 
     .Orientation "zmin" 
     .PortOnBound "True" 
     .ClipPickedPortToBound "False" 
     .Xrange "0", "2000" 
     .Yrange "0", "2000" 
     .Zrange "-937.5", "-937.5" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Create 
End With

'@ define boundaries

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Boundary
     .Xmin "electric" 
     .Xmax "electric" 
     .Ymin "magnetic" 
     .Ymax "magnetic" 
     .Zmin "expanded open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
End With

'@ define solver parameters

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .CalculationType "TD-S" 
     .StimulationPort "1" 
     .StimulationMode "1" 
     .SteadyStateLimit "-30" 
     .MeshAdaption "False" 
     .CalculateModesOnly "False" 
     .SParaSymmetry "False" 
     .StoreTDResultsInCache "False" 
     .FullDeembedding "False" 
     .UseDistributedComputing "False" 
     .DistributeMatrixCalculation "False" 
     .MPIParallelization "False" 
     .SuperimposePLWExcitation "False" 
End With

'@ delete shape: component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Solid.Delete "component1:solid3"

'@ change material: component1:solid2 to: Vacuum

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Solid.ChangeMaterial "component1:solid2", "Vacuum"

'@ delete material: SiO2

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Material.Delete "SiO2"

'@ define material: SiO2

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Material
     .Reset
     .Name "SiO2"
     .FrqType "all" 
     .Type "Normal" 
     .Epsilon "3.9" 
     .Mue "1" 
     .Kappa "0.0" 
     .TanD "0.025" 
     .TanDFreq "0.0" 
     .TanDGiven "True" 
     .TanDModel "ConstTanD" 
     .KappaM "0" 
     .TanDM "0.0" 
     .TanDMFreq "0.0" 
     .TanDMGiven "False" 
     .TanDMModel "ConstTanD" 
     .DispModelEps "None" 
     .DispModelMue "None" 
     .DispersiveFittingSchemeEps "General 1st" 
     .DispersiveFittingSchemeMue "General 1st" 
     .UseGeneralDispersionEps "False" 
     .UseGeneralDispersionMue "False" 
     .Rho "0" 
     .ThermalType "Normal" 
     .ThermalConductivity "0" 
     .HeatCapacity "0" 
     .MetabolicRate "0" 
     .BloodFlow "0" 
     .Colour "0", "1", "1" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ change material: component1:solid2 to: SiO2

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Solid.ChangeMaterial "component1:solid2", "SiO2"

'@ define brick: component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-200", "200" 
     .Yrange "-300", "300" 
     .Zrange "0", "60" 
     .Create
End With

'@ define brick: component1:solid4

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "Vacuum" 
     .Xrange "-200+300", "200" 
     .Yrange "-300+300", "300-300" 
     .Zrange "0", "60" 
     .Create
End With

'@ boolean subtract shapes: component1:solid3, component1:solid4

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Solid 
     .Version 9
     .Subtract "component1:solid3", "component1:solid4" 
End With

'@ transform: translate component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Vector "-600", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Component "" 
     .Material "" 
     .TranslateAdvanced 
End With

'@ transform: rotate component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Origin "CommonCenter" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "90" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .RotateAdvanced 
End With

'@ transform: translate component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Vector "0", "-600", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Component "" 
     .Material "" 
     .TranslateAdvanced 
End With

'@ transform: rotate component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Origin "CommonCenter" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "90" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .RotateAdvanced 
End With

'@ transform: translate component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Vector "600", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Component "" 
     .Material "" 
     .TranslateAdvanced 
End With

'@ transform: rotate component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Origin "CommonCenter" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "90" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Component "" 
     .Material "" 
     .RotateAdvanced 
End With

'@ transform: rotate component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Origin "CommonCenter" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "90" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .RotateAdvanced 
End With

'@ delete shape: component1:solid3_4

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Solid.Delete "component1:solid3_4"

'@ transform: translate component1:solid3

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Vector "0", "600", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .TranslateAdvanced 
End With

'@ set parametersweep options

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With ParameterSweep
    .SetSimulationType "Transient" 
End With

'@ add parsweep sequence: Sequence 1

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With ParameterSweep
     .AddSequence "Sequence 1" 
End With

'@ add watch: |S1,1|

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With ParameterSweep
     .AddSparameterWatch "magLin", "1", "1", "1", "1" 
End With

'@ add parsweep sequence: Sequence 2

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With ParameterSweep
     .AddSequence "Sequence 2" 
End With

'@ delete parsweep sequence: Sequence 2

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With ParameterSweep
     .DeleteSequence "Sequence 2" 
End With

'@ add parsweep parameter: Sequence 1:width

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With ParameterSweep
     .AddParameter "Sequence 1", "width", "True", "80", "120", "3" 
End With

'@ define brick: component1:solid4

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-400", "400" 
     .Yrange "-80", "80" 
     .Zrange "0", "60" 
     .Create
End With

'@ transform: rotate component1:solid4

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Origin "CommonCenter" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "90" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Component "" 
     .Material "" 
     .RotateAdvanced 
End With

'@ boolean add shapes: component1:solid4, component1:solid4_1

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Solid 
     .Version 9
     .Add "component1:solid4", "component1:solid4_1" 
End With

'@ define boundaries

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Boundary
     .Xmin "electric" 
     .Xmax "electric" 
     .Ymin "magnetic" 
     .Ymax "magnetic" 
     .Zmin "expanded open" 
     .Zmax "expanded open" 
     .Xsymmetry "electric" 
     .Ysymmetry "magnetic" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "isothermal" 
     .YsymmetryThermal "isothermal" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
End With

'@ define solver parameters

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .CalculationType "TD-S" 
     .StimulationPort "1" 
     .StimulationMode "1" 
     .SteadyStateLimit "-60" 
     .MeshAdaption "False" 
     .CalculateModesOnly "False" 
     .SParaSymmetry "False" 
     .StoreTDResultsInCache "False" 
     .FullDeembedding "False" 
     .UseDistributedComputing "False" 
     .DistributeMatrixCalculation "False" 
     .MPIParallelization "False" 
     .SuperimposePLWExcitation "False" 
End With

'@ define frequency range

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Solver.FrequencyRange "20", "100"

'@ define frequency domain solver parameters

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Mesh.SetCreator "High Frequency" 
With FDSolver
     .Reset 
     .Method "Hexahedral Mesh" 
     .OrderTet "Second" 
     .OrderSrf "First" 
     .UseDistributedComputing "False" 
     .NetworkComputingStrategy "RunRemote" 
     .NetworkComputingJobCount "3" 
     .Stimulation "1", "1" 
     .ResetExcitationList 
     .AutoNormImpedance "False" 
     .NormingImpedance "50" 
     .ModesOnly "False" 
     .AccuracyHex "1e-6" 
     .AccuracyTet "1e-4" 
     .AccuracySrf "1e-3" 
     .LimitIterations "False" 
     .MaxIterations "0" 
     .LimitCPUs "False" 
     .MaxCPUs "8" 
     .CalculateExcitationsInParallel "True" 
     .StoreAllResults "False" 
     .StoreResultsInCache "False" 
     .UseHelmholtzEquation "True" 
     .LowFrequencyStabilization "True" 
     .Type "Auto" 
     .MeshAdaptionHex "False" 
     .MeshAdaptionTet "True" 
     .AcceleratedRestart "True" 
     .HexMORSettings "", "1001" 
     .NewIterativeSolver "True" 
     .TDCompatibleMaterials "False" 
     .ExtrudeOpenBC "True" 
     .SetOpenBCTypeHex "Default" 
     .AddMonitorSamples "True" 
     .SParameterSweep "True" 
     .CalcStatBField "False" 
     .UseDoublePrecision "False" 
     .MixedOrder "False" 
     .PreconditionerAccuracyIntEq "0.15" 
     .MLFMMAccuracy "Default" 
     .MinMLFMMBoxSize "0.20" 
     .UseCFIEForCPECIntEq "true" 
     .UseFastRCSSweepIntEq "true" 
     .SetRCSSweepProperties "0.0", "0.0", "0","0.0", "0.0", "0", "0" 
     .SweepErrorThreshold "True", "0.01" 
     .SweepErrorChecks "2" 
     .SweepMinimumSamples "3" 
     .SweepConsiderAll "True" 
     .SweepConsiderReset 
     .InterpolationSamples "1001" 
     .SweepWeightEvanescent "1.0" 
     .AddSampleInterval "", "", "1", "Automatic", "True" 
     .AddSampleInterval "", "", "", "Automatic", "False" 
End With
With IESolver
     .Reset 
     .UseFastFrequencySweep "False" 
     .UseIEGroundPlane "False" 
     .PreconditionerType "Auto" 
End With
With IESolver
     .SetFMMFFCalcStopLevel "0" 
     .SetFMMFFCalcNumInterpPoints "6" 
     .UseFMMFarfieldCalc "True" 
End With

'@ define solver parameters

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .CalculationType "TD-S" 
     .StimulationPort "1" 
     .StimulationMode "1" 
     .SteadyStateLimit "-60" 
     .MeshAdaption "False" 
     .CalculateModesOnly "False" 
     .SParaSymmetry "False" 
     .StoreTDResultsInCache "False" 
     .FullDeembedding "False" 
     .UseDistributedComputing "False" 
     .DistributeMatrixCalculation "False" 
     .MPIParallelization "False" 
     .SuperimposePLWExcitation "False" 
End With

'@ delete parsweep parameter: Sequence 1:width

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "width" 
End With

'@ add parsweep parameter: Sequence 1:d

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With ParameterSweep
     .AddParameter "Sequence 1", "d", "True", "150", "130", "5" 
End With

'@ edit parsweep parameter: Sequence 1:d

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "d" 
     .AddParameter "Sequence 1", "d", "True", "110", "270", "5" 
End With

'@ define monitor: current (f=62.4)

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Monitor 
     .Reset 
     .Name "current (f=62.4)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Current" 
     .Frequency "62.4" 
     .Create 
End With

'@ define monitor: loss (f=62.4)

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Monitor 
     .Reset 
     .Name "loss (f=62.4)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Powerloss" 
     .Frequency "62.4" 
     .Create 
End With

'@ define monitor: current (f=74.64)

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Monitor 
     .Reset 
     .Name "current (f=74.64)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Current" 
     .Frequency "74.64" 
     .Create 
End With

'@ define monitor: loss (f=74.64)

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Monitor 
     .Reset 
     .Name "loss (f=74.64)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Powerloss" 
     .Frequency "74.64" 
     .Create 
End With

'@ define material: mwgold

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
With Material 
     .Reset 
     .Name "mwgold"
     .FrqType "all" 
     .Type "Normal" 
     .Epsilon "1" 
     .Mue "1" 
     .Kappa "0.0" 
     .TanD "0.0" 
     .TanDFreq "0.0" 
     .TanDGiven "False" 
     .TanDModel "ConstTanD" 
     .KappaM "0" 
     .TanDM "0.0" 
     .TanDMFreq "0.0" 
     .TanDMGiven "False" 
     .TanDMModel "ConstTanD" 
     .DispModelEps "Drude"  
     .EpsInfinity "1.0" 
     .DispCoeff1Eps "6.28*2175e12" 
     .DispCoeff2Eps "6.28*6.5e12" 
     .DispModelMue "None" 
     .DispersiveFittingSchemeEps "General 1st" 
     .DispersiveFittingSchemeMue "General 1st" 
     .UseGeneralDispersionEps "False" 
     .UseGeneralDispersionMue "False" 
     .Rho "0" 
     .ThermalType "Normal" 
     .ThermalConductivity "0" 
     .HeatCapacity "0" 
     .MetabolicRate "0" 
     .BloodFlow "0" 
     .Colour "1", "1", "0" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ define frequency range

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Solver.FrequencyRange "40", "100"

'@ change material: component1:solid1 to: PEC

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Solid.ChangeMaterial "component1:solid1", "PEC"

'@ change material: component1:solid1 to: mwgold

'[VERSION]2009.5|18.0.3|20090230[/VERSION]
Solid.ChangeMaterial "component1:solid1", "mwgold"

'@ set pba mesh type

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.MeshType "PBA"

'@ set units in materials

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Material.SetUnitInMaterial "mwgold", "THz", "nm" 
Material.SetUnitInMaterial "SiO2", "THz", "nm"

'@ define solver parameters

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .CalculationType "TD-S"
     .StimulationPort "1"
     .StimulationMode "1"
     .SteadyStateLimit "-60"
     .MeshAdaption "False"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ define frequency domain solver parameters

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.SetCreator "High Frequency" 
With FDSolver
     .Reset 
     .Method "Tetrahedral Mesh" 
     .OrderTet "Second" 
     .OrderHFMOR "1" 
     .OrderSrf "First" 
     .Stimulation "1", "1" 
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
     .CalculateExcitationsInParallel "True" 
     .StoreAllResults "False" 
     .StoreResultsInCache "False" 
     .UseHelmholtzEquation "True" 
     .LowFrequencyStabilization "True" 
     .Type "Auto" 
     .MeshAdaptionHex "False" 
     .MeshAdaptionTet "True" 
     .AcceleratedRestart "True" 
     .HexMORSettings "", "1001" 
     .NewIterativeSolver "True" 
     .TDCompatibleMaterials "False" 
     .ExtrudeOpenBC "True" 
     .SetOpenBCTypeHex "Default" 
     .SetOpenBCTypeTet "Default" 
     .AddMonitorSamples "True" 
     .SParameterSweep "True" 
     .CalcStatBField "False" 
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
     .SetRCSSweepProperties "0.0", "0.0", "0","0.0", "0.0", "0", "0" 
     .SweepErrorThreshold "True", "0.01" 
     .SweepErrorChecks "2" 
     .SweepMinimumSamples "3" 
     .SweepConsiderAll "True" 
     .SweepConsiderReset 
     .InterpolationSamples "1001" 
     .SweepWeightEvanescent "1.0" 
     .AddSampleInterval "", "", "1", "Automatic", "True" 
     .AddSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
End With
With IESolver
     .Reset 
     .UseFastFrequencySweep "True" 
     .UseIEGroundPlane "False" 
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
End With

'@ set tetrahedral mesh type

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.MeshType "Tetrahedral"

'@ define solver parameters

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .CalculationType "TD-S"
     .StimulationPort "1"
     .StimulationMode "1"
     .SteadyStateLimit "-60"
     .MeshAdaption "False"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ set pba mesh type

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.MeshType "PBA"

'@ define frequency domain solver parameters

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.SetCreator "High Frequency" 
With FDSolver
     .Reset 
     .Method "Tetrahedral Mesh" 
     .OrderTet "Second" 
     .OrderHFMOR "1" 
     .OrderSrf "First" 
     .Stimulation "1", "1" 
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
     .CalculateExcitationsInParallel "True" 
     .StoreAllResults "False" 
     .StoreResultsInCache "False" 
     .UseHelmholtzEquation "True" 
     .LowFrequencyStabilization "True" 
     .Type "Auto" 
     .MeshAdaptionHex "False" 
     .MeshAdaptionTet "True" 
     .AcceleratedRestart "True" 
     .HexMORSettings "", "1001" 
     .NewIterativeSolver "True" 
     .TDCompatibleMaterials "False" 
     .ExtrudeOpenBC "True" 
     .SetOpenBCTypeHex "Default" 
     .SetOpenBCTypeTet "Default" 
     .AddMonitorSamples "True" 
     .SParameterSweep "True" 
     .CalcStatBField "False" 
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
     .SetRCSSweepProperties "0.0", "0.0", "0","0.0", "0.0", "0", "0" 
     .SweepErrorThreshold "True", "0.01" 
     .SweepErrorChecks "2" 
     .SweepMinimumSamples "3" 
     .SweepConsiderAll "True" 
     .SweepConsiderReset 
     .InterpolationSamples "1001" 
     .SweepWeightEvanescent "1.0" 
     .AddSampleInterval "", "", "1", "Automatic", "True" 
     .AddSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
End With
With IESolver
     .Reset 
     .UseFastFrequencySweep "True" 
     .UseIEGroundPlane "False" 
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
End With

'@ set tetrahedral mesh type

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.MeshType "Tetrahedral"

'@ define solver parameters

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .CalculationType "TD-S"
     .StimulationPort "1"
     .StimulationMode "1"
     .SteadyStateLimit "-60"
     .MeshAdaption "False"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ set pba mesh type

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.MeshType "PBA"

'@ change material: component1:solid1 to: PEC

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid1", "PEC"

'@ change material: component1:solid1 to: mwgold

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid1", "mwgold"

'@ define solver parameters

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .CalculationType "TD-S"
     .StimulationPort "1"
     .StimulationMode "1"
     .SteadyStateLimit "-60"
     .MeshAdaption "False"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ change material: component1:solid1 to: PEC

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid1", "PEC"

'@ define material: mwgold

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With Material 
     .Reset 
     .Name "mwgold"
     .FrqType "all"
     .Type "Normal"
     .SetMaterialUnit "THz", "nm"
     .Epsilon "1"
     .Mue "1"
     .ThinPanel "False"
     .Thickness "0"
     .Kappa "0.0"
     .TanD "0.0"
     .TanDFreq "0.0"
     .TanDGiven "False"
     .TanDModel "ConstTanD"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .KappaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstTanD"
     .DispModelEps  "Drude"
     .EpsInfinity "1.0"
     .DispCoeff1Eps "6.28*2175e12"
     .DispCoeff2Eps "6.28*6.5e12"
     .DispModelMue "None"
     .DispersiveFittingSchemeEps "1st Order"
     .DispersiveFittingSchemeMue "1st Order"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMue "False"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Rho "0"
     .ThermalType "Normal"
     .ThermalConductivity "0"
     .HeatCapacity "0"
     .MetabolicRate "0"
     .BloodFlow "0"
     .VoxelConvection "0"
     .MechanicsType "Unused"
     .Colour "1", "1", "0" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ change material: component1:solid1 to: mwgold

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid1", "mwgold"

'@ change material: component1:solid3 to: PEC

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid3", "PEC"

'@ change material: component1:solid3_1 to: PEC

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid3_1", "PEC"

'@ change material: component1:solid3_2 to: PEC

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid3_2", "PEC"

'@ change material: component1:solid3_3 to: PEC

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid3_3", "PEC"

'@ change material: component1:solid4 to: PEC

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid4", "PEC"

'@ change material: component1:solid1 to: PEC

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid1", "PEC"

'@ change material: component1:solid1 to: mwgold

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid1", "mwgold"

'@ define frequency domain solver parameters

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.SetCreator "High Frequency" 
With FDSolver
     .Reset 
     .Method "Tetrahedral Mesh" 
     .OrderTet "Second" 
     .OrderHFMOR "1" 
     .OrderSrf "First" 
     .Stimulation "1", "1" 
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
     .CalculateExcitationsInParallel "True" 
     .StoreAllResults "False" 
     .StoreResultsInCache "False" 
     .UseHelmholtzEquation "True" 
     .LowFrequencyStabilization "True" 
     .Type "Auto" 
     .MeshAdaptionHex "False" 
     .MeshAdaptionTet "True" 
     .AcceleratedRestart "True" 
     .HexMORSettings "", "1001" 
     .NewIterativeSolver "True" 
     .TDCompatibleMaterials "False" 
     .ExtrudeOpenBC "True" 
     .SetOpenBCTypeHex "Default" 
     .SetOpenBCTypeTet "Default" 
     .AddMonitorSamples "True" 
     .SParameterSweep "True" 
     .CalcStatBField "False" 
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
     .SetRCSSweepProperties "0.0", "0.0", "0","0.0", "0.0", "0", "0" 
     .SweepErrorThreshold "True", "0.01" 
     .SweepErrorChecks "2" 
     .SweepMinimumSamples "3" 
     .SweepConsiderAll "True" 
     .SweepConsiderReset 
     .InterpolationSamples "1001" 
     .SweepWeightEvanescent "1.0" 
     .AddSampleInterval "", "", "1", "Automatic", "True" 
     .AddSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
End With
With IESolver
     .Reset 
     .UseFastFrequencySweep "True" 
     .UseIEGroundPlane "False" 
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
End With

'@ set tetrahedral mesh type

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.MeshType "Tetrahedral"

'@ define solver parameters

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .CalculationType "TD-S"
     .StimulationPort "1"
     .StimulationMode "1"
     .SteadyStateLimit "-60"
     .MeshAdaption "False"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ set pba mesh type

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Mesh.MeshType "PBA"

'@ change material: component1:solid3 to: mwgold

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid3", "mwgold"

'@ change material: component1:solid3_1 to: mwgold

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid3_1", "mwgold"

'@ change material: component1:solid3_2 to: mwgold

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid3_2", "mwgold"

'@ change material: component1:solid3_3 to: mwgold

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid3_3", "mwgold"

'@ change material: component1:solid4 to: mwgold

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.ChangeMaterial "component1:solid4", "mwgold"

'@ define monitor: e-field (f=62.4)

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With Monitor 
     .Delete "current (f=62.4)" 
End With 
With Monitor 
     .Reset 
     .Name "e-field (f=62.4)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "62.4" 
     .Create 
End With

'@ define monitor: e-field (f=74.64)

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With Monitor 
     .Delete "current (f=74.64)" 
End With 
With Monitor 
     .Reset 
     .Name "e-field (f=74.64)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "74.64" 
     .Create 
End With

'@ define material: SiO2

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With Material 
     .Reset 
     .Name "SiO2"
     .FrqType "all"
     .Type "Normal"
     .SetMaterialUnit "THz", "nm"
     .Epsilon "3.9"
     .Mue "1"
     .ThinPanel "False"
     .Thickness "0"
     .Kappa "0.0"
     .TanD "0"
     .TanDFreq "0.0"
     .TanDGiven "True"
     .TanDModel "ConstTanD"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .KappaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstTanD"
     .DispModelEps "None"
     .DispModelMue "None"
     .DispersiveFittingSchemeEps "1st Order"
     .DispersiveFittingSchemeMue "1st Order"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMue "False"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Rho "0"
     .ThermalType "Normal"
     .ThermalConductivity "0"
     .HeatCapacity "0"
     .MetabolicRate "0"
     .BloodFlow "0"
     .VoxelConvection "0"
     .MechanicsType "Unused"
     .Colour "0", "1", "1" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ delete monitor: e-field (f=62.4)

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Monitor.Delete "e-field (f=62.4)"

'@ delete monitor: e-field (f=74.64)

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Monitor.Delete "e-field (f=74.64)"

'@ delete monitor: loss (f=62.4)

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Monitor.Delete "loss (f=62.4)"

'@ delete monitor: loss (f=74.64)

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Monitor.Delete "loss (f=74.64)"

'@ delete parsweep parameter: Sequence 1:d

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "d" 
End With

'@ add parsweep parameter: Sequence 1:loss

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With ParameterSweep
     .AddParameter "Sequence 1", "loss", "True", "0.02", "0.03", "3" 
End With

'@ define material: SiO2

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With Material 
     .Reset 
     .Name "SiO2"
     .FrqType "all"
     .Type "Normal"
     .SetMaterialUnit "THz", "nm"
     .Epsilon "2"
     .Mue "1"
     .ThinPanel "False"
     .Thickness "0"
     .Kappa "0.0"
     .TanD "0"
     .TanDFreq "0.0"
     .TanDGiven "True"
     .TanDModel "ConstTanD"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .KappaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstTanD"
     .DispModelEps "None"
     .DispModelMue "None"
     .DispersiveFittingSchemeEps "1st Order"
     .DispersiveFittingSchemeMue "1st Order"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMue "False"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Rho "0"
     .ThermalType "Normal"
     .ThermalConductivity "0"
     .HeatCapacity "0"
     .MetabolicRate "0"
     .BloodFlow "0"
     .VoxelConvection "0"
     .MechanicsType "Unused"
     .Colour "0", "1", "1" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ delete parsweep parameter: Sequence 1:loss

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "loss" 
End With

'@ add parsweep sequence: Sequence 2

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With ParameterSweep
     .AddSequence "Sequence 2" 
End With

'@ delete parsweep sequence: Sequence 2

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With ParameterSweep
     .DeleteSequence "Sequence 2" 
End With

'@ add parsweep parameter: Sequence 1:e

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With ParameterSweep
     .AddParameter "Sequence 1", "e", "True", "3.7", "4.1", "5" 
End With

'@ define monitor: loss (f=61.9)

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With Monitor 
     .Reset 
     .Name "loss (f=61.9)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Powerloss" 
     .Frequency "61.9" 
     .Create 
End With

'@ define monitor: loss (f=73.7)

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With Monitor 
     .Reset 
     .Name "loss (f=73.7)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Powerloss" 
     .Frequency "73.7" 
     .Create 
End With

'@ define material colour: SiO2

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With Material 
     .Name "SiO2" 
     .Colour "0.752941", "0.752941", "0.752941" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .ChangeColour 
End With

'@ switch working plane

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Plot.DrawWorkplane "false"

'@ activate global coordinates

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
WCS.ActivateWCS "global"

'@ define material colour: SiO2

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
With Material 
     .Name "SiO2" 
     .Colour "0.752941", "0.752941", "0.752941" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .ChangeColour 
End With

'@ switch working plane

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Plot.DrawWorkplane "true"

'@ delete shapes

'[VERSION]2011.3|21.0.0|20110513[/VERSION]
Solid.Delete "component1:solid3" 
Solid.Delete "component1:solid3_1" 
Solid.Delete "component1:solid3_2" 
Solid.Delete "component1:solid3_3"

'@ set mesh properties (for backward compatibility)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     .SetMeshType "Hex"
     .Set "Version", 0%
     .SetMeshType "Tet"
     .Set "Version", 0%
     .SetMeshType "Srf"
     .Set "Version", 0%
End With
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     .Set "CurvatureOrderPolicy", "off" 
     .SetMeshType "Plane" 
     .Set "CurvatureOrderPolicy", "off" 
End With

'@ change solver type

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
ChangeSolverType "HF Time Domain"

'@ define time domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .Method "Hexahedral"
     .CalculationType "TD-S"
     .StimulationPort "1"
     .StimulationMode "1"
     .SteadyStateLimit "-60"
     .MeshAdaption "False"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ delete parsweep parameter: Sequence 1:e

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "e" 
End With

'@ add parsweep parameter: Sequence 1:d

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "d", "50", "200", "6", "False" 
End With

'@ set mesh properties (Hexahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     .SetMeshType "Hex" 
     .Set "Version", 0%
End With
With Mesh 
     .UseRatioLimit "True" 
     .RatioLimit "20" 
     .LinesPerWavelength "10" 
     .MinimumStepNumber "5" 
     .Automesh "True" 
     .MeshType "PBA" 
     .SetCreator "High Frequency" 
End With

'@ delete shape: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid4"

'@ pick center point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Pick.PickCenterpointFromId "component1:solid2", "1"

'@ align wcs with point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
WCS.AlignWCSWithSelected "Point"

'@ define brick: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "SiO2" 
     .Xrange "-1200/2", "1200/2" 
     .Yrange "-300/2+400/2", "300/2+400/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ change material: component1:solid3 to: mwgold

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.ChangeMaterial "component1:solid3", "mwgold"

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-300/2", "300/2" 
     .Yrange "-400/2", "400/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean add shapes: component1:solid3, component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Add "component1:solid3", "component1:solid4"

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-800/2", "800/2" 
     .Yrange "-300/2-400/2", "300/2-400/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean add shapes: component1:solid3, component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Add "component1:solid3", "component1:solid4"

'@ set mesh properties (Hexahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     .SetMeshType "Hex" 
     .Set "Version", 0%
End With
With Mesh 
     .UseRatioLimit "True" 
     .RatioLimit "20" 
     .LinesPerWavelength "10" 
     .MinimumStepNumber "5" 
     .Automesh "True" 
     .MeshType "PBA" 
     .SetCreator "High Frequency" 
End With

'@ create group: meshgroup1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.Add "meshgroup1", "mesh"

'@ add items to group: "meshgroup1"

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.AddItem "solid$component1:solid3", "meshgroup1"

'@ delete parsweep parameter: Sequence 1:d

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "d" 
End With

'@ add parsweep parameter: Sequence 1:l3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "l3", "300", "800", "3", "False" 
End With

'@ delete monitor: loss (f=73.7)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Monitor.Delete "loss (f=73.7)"

'@ delete monitor: loss (f=61.9)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Monitor.Delete "loss (f=61.9)"

'@ define monitor: e-field (f=58.5)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Reset 
     .Name "e-field (f=58.5)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "58.5" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: h-field (f=58.5)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Reset 
     .Name "h-field (f=58.5)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Hfield" 
     .Frequency "58.5" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: loss (f=58.5)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Reset 
     .Name "loss (f=58.5)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Powerloss" 
     .Frequency "58.5" 
     .Create 
End With

'@ define boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Boundary
     .Xmin "electric" 
     .Xmax "electric" 
     .Ymin "magnetic" 
     .Ymax "magnetic" 
     .Zmin "expanded open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .ApplyInAllDirectionsThermal "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
End With

'@ define monitor: e-field (f=52)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Delete "e-field (f=58.5)" 
End With 
With Monitor 
     .Reset 
     .Name "e-field (f=52)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "52" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: h-field (f=52)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Delete "h-field (f=58.5)" 
End With 
With Monitor 
     .Reset 
     .Name "h-field (f=52)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Hfield" 
     .Frequency "52" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: loss (f=52)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Delete "loss (f=58.5)" 
End With 
With Monitor 
     .Reset 
     .Name "loss (f=52)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Powerloss" 
     .Frequency "52" 
     .Create 
End With

'@ define monitor: e-field (f=74)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Delete "e-field (f=52)" 
End With 
With Monitor 
     .Reset 
     .Name "e-field (f=74)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "74" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: h-field (f=74)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Delete "h-field (f=52)" 
End With 
With Monitor 
     .Reset 
     .Name "h-field (f=74)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Hfield" 
     .Frequency "74" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: loss (f=74)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Delete "loss (f=52)" 
End With 
With Monitor 
     .Reset 
     .Name "loss (f=74)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Powerloss" 
     .Frequency "74" 
     .Create 
End With

'@ edit parsweep parameter: Sequence 1:l3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "l3" 
     .AddParameter_Samples "Sequence 1", "l3", "300", "1200", "3", "False" 
End With

'@ define monitor: e-field (f=52)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Reset 
     .Name "e-field (f=52)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "52" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: loss (f=52)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Reset 
     .Name "loss (f=52)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Powerloss" 
     .Frequency "52" 
     .Create 
End With

'@ set mesh properties (Hexahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     .SetMeshType "Hex" 
     .Set "Version", 0%
End With
With Mesh 
     .UseRatioLimit "True" 
     .RatioLimit "20" 
     .LinesPerWavelength "10" 
     .MinimumStepNumber "5" 
     .Automesh "True" 
     .MeshType "PBA" 
     .SetCreator "High Frequency" 
End With

'@ delete shape: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid3"

'@ define brick: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1200/2", "1200/2" 
     .Yrange "-1200/2", "1200/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1200/2+300", "1200/2-300" 
     .Yrange "-1200/2+300", "1200/2-300" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean subtract shapes: component1:solid3, component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Subtract "component1:solid3", "component1:solid4"

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-(1300)-2*200/2+0*(1200/2-(1300)-2*200/2-300)", "(1300)-2*200/2+0*(1200/2-(1300)-2*200/2-300)" 
     .Yrange "1200/2-300", "1200/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean subtract shapes: component1:solid3, component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Subtract "component1:solid3", "component1:solid4"

'@ delete monitor: loss (f=52)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Monitor.Delete "loss (f=52)"

'@ delete monitor: loss (f=74)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Monitor.Delete "loss (f=74)"

'@ delete monitor: h-field (f=74)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Monitor.Delete "h-field (f=74)"

'@ define monitor: e-field (f=46.6)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Delete "e-field (f=52)" 
End With 
With Monitor 
     .Reset 
     .Name "e-field (f=46.6)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "46.6" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: e-field (f=44)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Reset 
     .Name "e-field (f=44)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "44" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: e-field (f=76.4)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Delete "e-field (f=46.6)" 
End With 
With Monitor 
     .Reset 
     .Name "e-field (f=76.4)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "76.4" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ define monitor: e-field (f=96)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Monitor 
     .Delete "e-field (f=74)" 
End With 
With Monitor 
     .Reset 
     .Name "e-field (f=96)" 
     .Dimension "Volume" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .Frequency "96" 
     .UseSubvolume "False" 
     .SetSubvolume  "0",  "2000",  "0",  "2000",  "-1500",  "1750" 
     .Create 
End With

'@ change solver type

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
ChangeSolverType "HF Frequency Domain"

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Mesh.SetCreator "High Frequency" 
With FDSolver
     .Reset 
     .SetMethod "Hexahedral", "General purpose" 
     .OrderTet "Second" 
     .OrderSrf "First" 
     .Stimulation "1", "1" 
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
     .MeshAdaptionTet "True" 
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
     .SetNumberOfResultDataSamples "1001" 
     .SweepWeightEvanescent "1.0" 
     .AccuracyROM "1e-4" 
     .AddSampleInterval "40", "100", "61", "Equidistant", "True" 
     .AddSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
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
     .OldRCSSweepDefintion "True" 
     .SetAccuracySetting "Custom" 
     .CalculateSParaforFieldsources "True" 
End With

'@ change solver type

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
ChangeSolverType "HF Time Domain"

'@ define time domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .Method "Hexahedral"
     .CalculationType "TD-S"
     .StimulationPort "1"
     .StimulationMode "1"
     .SteadyStateLimit "-60"
     .MeshAdaption "False"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ add parsweep parameter: Sequence 1:pos

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "pos", "0", "1", "3", "False" 
End With

'@ set mesh properties (Hexahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     .SetMeshType "Hex" 
     .Set "Version", 0%
End With
With Mesh 
     .UseRatioLimit "True" 
     .RatioLimit "20" 
     .LinesPerWavelength "10" 
     .MinimumStepNumber "5" 
     .Automesh "True" 
     .MeshType "PBA" 
     .SetCreator "High Frequency" 
End With

'@ define frequency range

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solver.FrequencyRange "40", "90"

'@ set mesh properties (Hexahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     .SetMeshType "Hex" 
     .Set "Version", 0%
End With
With Mesh 
     .UseRatioLimit "True" 
     .RatioLimit "20" 
     .LinesPerWavelength "10" 
     .MinimumStepNumber "5" 
     .Automesh "True" 
     .MeshType "PBA" 
     .SetCreator "High Frequency" 
End With

'@ delete parsweep parameter: Sequence 1:pos

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "pos" 
End With

'@ add parsweep parameter: Sequence 1:d

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "d", "100", "300", "5", "False" 
End With

'@ add parsweep parameter: Sequence 1:a

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "a", "600", "1600", "11", "False" 
End With

'@ add parsweep parameter: Sequence 1:gap

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "gap", "50", "250", "5", "False" 
End With

'@ set mesh properties (Hexahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     .SetMeshType "Hex" 
     .Set "Version", 0%
End With
With Mesh 
     .UseRatioLimit "True" 
     .RatioLimit "20" 
     .LinesPerWavelength "10" 
     .MinimumStepNumber "5" 
     .Automesh "True" 
     .MeshType "PBA" 
     .SetCreator "High Frequency" 
End With

'@ define frequency range

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solver.FrequencyRange "50", "100"

'@ set mesh properties (Hexahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     .SetMeshType "Hex" 
     .Set "Version", 0%
End With
With Mesh 
     .UseRatioLimit "True" 
     .RatioLimit "20" 
     .LinesPerWavelength "10" 
     .MinimumStepNumber "5" 
     .Automesh "True" 
     .MeshType "PBA" 
     .SetCreator "High Frequency" 
End With

'@ edit parsweep parameter: Sequence 1:a

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "a" 
     .AddParameter_Samples "Sequence 1", "a", "700", "1700", "11", "False" 
End With

'@ edit parsweep parameter: Sequence 1:gap

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "gap" 
     .AddParameter_Samples "Sequence 1", "gap", "0", "300", "7", "False" 
End With

'@ add parsweep parameter: Sequence 1:width

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "width", "100", "300", "5", "False" 
End With

'@ edit parsweep parameter: Sequence 1:d

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "d" 
     .AddParameter_Samples "Sequence 1", "d", "50", "300", "6", "False" 
End With

'@ delete port: port1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Port.Delete "1"

'@ delete port: port2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Port.Delete "2"

'@ delete monitor: e-field (f=44)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Monitor.Delete "e-field (f=44)"

'@ delete monitor: e-field (f=76.4)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Monitor.Delete "e-field (f=76.4)"

'@ delete monitor: e-field (f=96)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Monitor.Delete "e-field (f=96)"

'@ define boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Boundary
     .Xmin "unit cell" 
     .Xmax "unit cell" 
     .Ymin "unit cell" 
     .Ymax "unit cell" 
     .Zmin "expanded open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .ApplyInAllDirectionsThermal "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
     .XPeriodicShift "0.0" 
     .YPeriodicShift "0.0" 
     .ZPeriodicShift "0.0" 
     .PeriodicUseConstantAngles "False" 
     .SetPeriodicBoundaryAngles "0.0", "0.0" 
     .SetPeriodicBoundaryAnglesDirection "outward" 
     .UnitCellFitToBoundingBox "True" 
     .UnitCellDs1 "0.0" 
     .UnitCellDs2 "0.0" 
     .UnitCellAngle "90.0" 
End With

'@ define Floquet port boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With FloquetPort
     .Reset
     .SetDialogTheta "0" 
     .SetDialogPhi "0" 
     .SetPolarizationIndependentOfScanAnglePhi "0.0", "False"  
     .SetSortCode "+beta/pw" 
     .SetCustomizedListFlag "False" 
     .Port "Zmax" 
     .SetNumberOfModesConsidered "2" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "True" 
     .Port "Zmin" 
     .SetNumberOfModesConsidered "2" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "True" 
End With

'@ define frequency range

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solver.FrequencyRange "50", "100"

'@ define port: 1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Port 
     .Reset 
     .PortNumber "1" 
     .Label "" 
     .NumberOfModes "1" 
     .AdjustPolarization "False" 
     .PolarizationAngle "0.0" 
     .ReferencePlaneDistance "0" 
     .TextSize "50" 
     .Coordinates "Full" 
     .Orientation "zmax" 
     .PortOnBound "True" 
     .ClipPickedPortToBound "False" 
     .Xrange "0", "2000" 
     .Yrange "0", "2000" 
     .Zrange "1950", "1950" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Create 
End With

'@ change solver type

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
ChangeSolverType "HF Frequency Domain"

'@ delete port: port1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Port.Delete "1"

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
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
     .MeshAdaptionTet "True" 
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
     .SetNumberOfResultDataSamples "1001" 
     .SweepWeightEvanescent "1.0" 
     .AccuracyROM "1e-4" 
     .AddSampleInterval "", "", "1", "Automatic", "True" 
     .AddSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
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
     .OldRCSSweepDefintion "True" 
     .SetAccuracySetting "Custom" 
     .CalculateSParaforFieldsources "True" 
End With

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "4" 
     .Set "StepsPerWaveFar", "4" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ create group: meshgroup2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.Add "meshgroup2", "mesh"

'@ set local mesh properties for: meshgroup2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup2")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "50"
     End With
End With

'@ add items to group: "meshgroup2"

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.AddItem "solid$component1:solid3", "meshgroup2"

'@ set local mesh properties for: meshgroup2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup2")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "100"
     End With
End With

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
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
     .SetNumberOfResultDataSamples "1001" 
     .SweepWeightEvanescent "1.0" 
     .AccuracyROM "1e-4" 
     .AddSampleInterval "", "", "51", "Equidistant", "True" 
     .AddInactiveSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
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
     .OldRCSSweepDefintion "True" 
     .SetAccuracySetting "Custom" 
     .CalculateSParaforFieldsources "True" 
End With

'@ delete shape: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid3"

'@ define brick: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-2000/2", "2000/2" 
     .Yrange "-2000/2", "2000/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ delete shape: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid3"

'@ define brick: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1300/2", "1300/2" 
     .Yrange "-(1300)/2", "(1300)/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1300/2+200", "1300/2-200" 
     .Yrange "-(1300)/2+200", "(1300)/2-200" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean subtract shapes: component1:solid3, component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Subtract "component1:solid3", "component1:solid4"

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-(1300)-2*200/2", "(1300)-2*200/2" 
     .Yrange "(1300)/2-200", "(1300)/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean subtract shapes: component1:solid3, component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Subtract "component1:solid3", "component1:solid4"

'@ set parametersweep options

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
    .SetSimulationType "Frequency" 
End With

'@ delete parsweep sequence: Sequence 1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteSequence "Sequence 1" 
End With

'@ add parsweep sequence: Sequence 1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddSequence "Sequence 1" 
End With

'@ add parsweep parameter: Sequence 1:ylength

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "ylength", "1000", "1500", "3", "False" 
End With

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "SiO2" 
     .Xrange "-p/2", "p/2" 
     .Yrange "-p/2", "p/2" 
     .Zrange "0", "600" 
     .Create
End With

'@ boolean insert shapes: component1:solid4, component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Insert "component1:solid4", "component1:solid3"

'@ pick center point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Pick.PickCenterpointFromId "component1:solid4", "22"

'@ align wcs with point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
WCS.AlignWCSWithSelected "Point"

'@ define brick: component1:solid5

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid5" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1100/2", "1100/2" 
     .Yrange "-(1100)/2", "(1100)/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ define brick: component1:solid6

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid6" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1100/2+200", "1100/2-200" 
     .Yrange "-(1100)/2+200", "(1100)/2-200" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean subtract shapes: component1:solid5, component1:solid6

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Subtract "component1:solid5", "component1:solid6"

'@ define brick: component1:solid6

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid6" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-(1100)-2*200/2", "(1100)-2*200/2" 
     .Yrange "(1100)/2-200", "(1100)/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean subtract shapes: component1:solid5, component1:solid6

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Subtract "component1:solid5", "component1:solid6"

'@ transform: rotate component1:solid5

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid5" 
     .Origin "Free" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "90" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Rotate" 
End With

'@ delete parsweep parameter: Sequence 1:ylength

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "ylength" 
End With

'@ add parsweep parameter: Sequence 1:gap2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "gap2", "100", "300", "1", "False" 
End With

'@ edit parsweep parameter: Sequence 1:gap2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "gap2" 
     .AddParameter_Samples "Sequence 1", "gap2", "100", "300", "3", "False" 
End With

'@ delete parsweep parameter: Sequence 1:gap2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "gap2" 
End With

'@ add parsweep parameter: Sequence 1:d2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "d2", "400", "500", "2", "False" 
End With

'@ edit parsweep parameter: Sequence 1:d2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "d2" 
     .AddParameter_Samples "Sequence 1", "d2", "300", "500", "3", "False" 
End With

'@ define frequency range

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solver.FrequencyRange "50", "100"

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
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
     .SetNumberOfResultDataSamples "1001" 
     .SweepWeightEvanescent "1.0" 
     .AccuracyROM "1e-4" 
     .AddSampleInterval "50", "100", "51", "Equidistant", "True" 
     .AddInactiveSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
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
     .OldRCSSweepDefintion "True" 
     .SetAccuracySetting "Custom" 
     .CalculateSParaforFieldsources "True" 
End With

'@ define Floquet port boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With FloquetPort
     .Reset
     .SetDialogTheta "0" 
     .SetDialogPhi "0" 
     .SetPolarizationIndependentOfScanAnglePhi "0.0", "False"  
     .SetSortCode "+beta/pw" 
     .SetCustomizedListFlag "False" 
     .Port "Zmax" 
     .SetNumberOfModesConsidered "2" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "False" 
     .Port "Zmin" 
     .SetNumberOfModesConsidered "2" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "False" 
End With

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "4" 
     .Set "StepsPerWaveFar", "4" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ create group: meshgroup3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.Add "meshgroup3", "mesh"

'@ set local mesh properties for: meshgroup3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup3")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "100"
     End With
End With

'@ add items to group: "meshgroup3"

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.AddItem "solid$component1:solid5", "meshgroup3"

'@ create group: meshgroup4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.Add "meshgroup4", "mesh"

'@ set local mesh properties for: meshgroup4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup4")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "50"
     End With
End With

'@ add items to group: "meshgroup4"

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.AddItem "solid$component1:solid3", "meshgroup4"

'@ set local mesh properties for: meshgroup3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup3")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "50"
     End With
End With

'@ set local mesh properties for: meshgroup4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup4")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "100"
     End With
End With

'@ set local mesh properties for: meshgroup3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup3")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "100"
     End With
End With

'@ define Floquet port boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With FloquetPort
     .Reset
     .SetDialogTheta "0" 
     .SetDialogPhi "0" 
     .SetPolarizationIndependentOfScanAnglePhi "0.0", "False"  
     .SetSortCode "+beta/pw" 
     .SetCustomizedListFlag "False" 
     .Port "Zmax" 
     .SetNumberOfModesConsidered "2" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "True" 
     .Port "Zmin" 
     .SetNumberOfModesConsidered "2" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "True" 
End With

'@ delete parsweep parameter: Sequence 1:d2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "d2" 
End With

'@ add parsweep parameter: Sequence 1:gap

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "gap", "300", "400", "2", "False" 
End With

'@ add parsweep parameter: Sequence 1:gap2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "gap2", "300", "400", "2", "False" 
End With

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "4" 
     .Set "StepsPerWaveFar", "4" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ delete parsweep parameter: Sequence 1:gap

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "gap" 
End With

'@ delete parsweep parameter: Sequence 1:gap2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "gap2" 
End With

'@ add parsweep parameter: Sequence 1:d

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "d", "200", "600", "3", "False" 
End With

'@ add parsweep parameter: Sequence 1:d2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "d2", "200", "600", "3", "False" 
End With

'@ delete shape: component1:solid5

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid5"

'@ delete shape: component1:solid1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid1"

'@ delete shape: component1:solid2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid2"

'@ delete shape: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid3"

'@ delete shape: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid4"

'@ align wcs with global coordinates

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
WCS.AlignWCSWithGlobalCoordinates

'@ define brick: component1:solid1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid1" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-p/2", "p/2" 
     .Yrange "-p/2", "p/2" 
     .Zrange "0", "100" 
     .Create
End With

'@ pick center point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Pick.PickCenterpointFromId "component1:solid1", "1"

'@ align wcs with point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
WCS.AlignWCSWithSelected "Point"

'@ define brick: component1:solid2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid2" 
     .Component "component1" 
     .Material "SiO2" 
     .Xrange "-p/2", "p/2" 
     .Yrange "-p/2", "p/2" 
     .Zrange "0", "d" 
     .Create
End With

'@ pick center point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Pick.PickCenterpointFromId "component1:solid2", "1"

'@ align wcs with point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
WCS.AlignWCSWithSelected "Point"

'@ define brick: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1302/2", "1302/2" 
     .Yrange "-1302/2", "1302/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1302/2+200", "1302/2-200" 
     .Yrange "-1302/2+200", "1302/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean subtract shapes: component1:solid3, component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Subtract "component1:solid3", "component1:solid4"

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "SiO2" 
     .Xrange "-p/2", "p/2" 
     .Yrange "-p/2", "p/2" 
     .Zrange "0", "258" 
     .Create
End With

'@ boolean insert shapes: component1:solid4, component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Insert "component1:solid4", "component1:solid3"

'@ pick center point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Pick.PickCenterpointFromId "component1:solid4", "15"

'@ align wcs with point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
WCS.AlignWCSWithSelected "Point"

'@ define brick: component1:solid5

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid5" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1419/2", "1419/2" 
     .Yrange "-1419/2", "1419/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ define brick: component1:solid6

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid6" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1419/2+200", "1419/2-200" 
     .Yrange "-1419/2+200", "1419/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ boolean subtract shapes: component1:solid5, component1:solid6

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Subtract "component1:solid5", "component1:solid6"

'@ transform: rotate component1:solid5

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid5" 
     .Origin "Free" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "25" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Rotate" 
End With

'@ define frequency range

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solver.FrequencyRange "30", "80"

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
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
     .SetNumberOfResultDataSamples "201" 
     .SweepWeightEvanescent "1.0" 
     .AccuracyROM "1e-4" 
     .AddSampleInterval "30", "80", "51", "Equidistant", "True" 
     .AddInactiveSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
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
     .OldRCSSweepDefintion "True" 
     .SetAccuracySetting "Custom" 
     .CalculateSParaforFieldsources "True" 
End With

'@ create group: meshgroup5

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.Add "meshgroup5", "mesh"

'@ set local mesh properties for: meshgroup5

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup5")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "100"
     End With
End With

'@ add items to group: "meshgroup5"

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.AddItem "solid$component1:solid3", "meshgroup5"

'@ create group: meshgroup6

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.Add "meshgroup6", "mesh"

'@ set local mesh properties for: meshgroup6

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup6")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "100"
     End With
End With

'@ add items to group: "meshgroup6"

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.AddItem "solid$component1:solid5", "meshgroup6"

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "4" 
     .Set "StepsPerWaveFar", "4" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ switch bounding box

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Plot.DrawBox "False"

'@ switch working plane

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Plot.DrawWorkplane "false"

'@ switch bounding box

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Plot.DrawBox "True"

'@ switch working plane

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Plot.DrawWorkplane "true"

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "4" 
     .Set "StepsPerWaveFar", "4" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ delete shape: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid4"

'@ delete shape: component1:solid5

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid5"

'@ delete shape: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid3"

'@ define material: SiO2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Material 
     .Reset 
     .Name "SiO2"
     .Folder ""
     .FrqType "all"
     .Type "Normal"
     .MaterialUnit "Frequency", "THz"
     .MaterialUnit "Geometry", "nm"
     .MaterialUnit "Time", "s"
     .Epsilon "2"
     .Mue "1"
     .Sigma "0.0"
     .TanD "0.0025"
     .TanDFreq "0.0"
     .TanDGiven "True"
     .TanDModel "ConstTanD"
     .EnableUserConstTanDModelOrderEps "True"
     .ConstTanDModelOrderEps "1"
     .SetElParametricConductivity "False"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .SigmaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstTanD"
     .EnableUserConstTanDModelOrderMue "True"
     .ConstTanDModelOrderMue "1"
     .SetMagParametricConductivity "False"
     .DispModelEps "None"
     .DispModelMue "None"
     .DispersiveFittingSchemeEps "1st Order"
     .DispersiveFittingSchemeMue "1st Order"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMue "False"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Rho "0"
     .ThermalType "Normal"
     .ThermalConductivity "0"
     .HeatCapacity "0"
     .MetabolicRate "0"
     .BloodFlow "0"
     .VoxelConvection "0"
     .MechanicsType "Unused"
     .Colour "0.752941", "0.752941", "0.752941" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ pick center point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Pick.PickCenterpointFromId "component1:solid2", "1"

'@ align wcs with point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
WCS.AlignWCSWithSelected "Point"

'@ define material: SiO2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Material 
     .Reset 
     .Name "SiO2"
     .Folder ""
     .FrqType "all"
     .Type "Normal"
     .MaterialUnit "Frequency", "THz"
     .MaterialUnit "Geometry", "nm"
     .MaterialUnit "Time", "s"
     .Epsilon "3.9"
     .Mue "1"
     .Sigma "0.0"
     .TanD "0.0025"
     .TanDFreq "0.0"
     .TanDGiven "True"
     .TanDModel "ConstTanD"
     .EnableUserConstTanDModelOrderEps "True"
     .ConstTanDModelOrderEps "1"
     .SetElParametricConductivity "False"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .SigmaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstTanD"
     .EnableUserConstTanDModelOrderMue "True"
     .ConstTanDModelOrderMue "1"
     .SetMagParametricConductivity "False"
     .DispModelEps "None"
     .DispModelMue "None"
     .DispersiveFittingSchemeEps "1st Order"
     .DispersiveFittingSchemeMue "1st Order"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMue "False"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Rho "0"
     .ThermalType "Normal"
     .ThermalConductivity "0"
     .HeatCapacity "0"
     .MetabolicRate "0"
     .BloodFlow "0"
     .VoxelConvection "0"
     .MechanicsType "Unused"
     .Colour "0.752941", "0.752941", "0.752941" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ define curve polygon: curve1:polygon1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Polygon 
     .Reset 
     .Name "polygon1" 
     .Curve "curve1" 
     .Point "-580", "380" 
     .LineTo "380", "420" 
     .LineTo "300", "-740" 
     .LineTo "-620", "-780" 
     .LineTo "-580", "380" 
     .Create 
End With

'@ define extrudeprofile: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ExtrudeCurve
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "mwgold" 
     .Thickness "-100" 
     .Twistangle "0.0" 
     .Taperangle "0.0" 
     .Curve "curve1:polygon1" 
     .Create
End With

'@ delete shape: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid3"

'@ delete curve: curve1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Curve.DeleteCurve "curve1"

'@ define brick: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-1200/2", "1200/2" 
     .Yrange "-100/2", "100/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-300/2", "300/2" 
     .Yrange "-800/2", "800/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ delete shape: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid4"

'@ define brick: component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-800/2", "800/2" 
     .Yrange "-200/2", "200/2" 
     .Zrange "0", "50" 
     .Create
End With

'@ transform: rotate component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Origin "Free" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "50" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Rotate" 
End With

'@ boolean add shapes: component1:solid3, component1:solid4

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Add "component1:solid3", "component1:solid4"

'@ transform: rotate component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Origin "Free" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "30" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Rotate" 
End With

'@ define boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Boundary
     .Xmin "periodic" 
     .Xmax "periodic" 
     .Ymin "periodic" 
     .Ymax "periodic" 
     .Zmin "expanded open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .ApplyInAllDirectionsThermal "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
     .XPeriodicShift "0.0" 
     .YPeriodicShift "0.0" 
     .ZPeriodicShift "0.0" 
     .PeriodicUseConstantAngles "False" 
End With

'@ define port: 1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Port 
     .Reset 
     .PortNumber "1" 
     .Label "" 
     .NumberOfModes "1" 
     .AdjustPolarization "False" 
     .PolarizationAngle "0.0" 
     .ReferencePlaneDistance "0" 
     .TextSize "50" 
     .Coordinates "Full" 
     .Orientation "zmax" 
     .PortOnBound "True" 
     .ClipPickedPortToBound "False" 
     .Xrange "-1000", "1000" 
     .Yrange "-1000", "1000" 
     .Zrange "1712.6929909091", "1712.6929909091" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Create 
End With

'@ define port: 2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Port 
     .Reset 
     .PortNumber "2" 
     .Label "" 
     .NumberOfModes "1" 
     .AdjustPolarization "False" 
     .PolarizationAngle "0.0" 
     .ReferencePlaneDistance "0" 
     .TextSize "50" 
     .Coordinates "Full" 
     .Orientation "zmin" 
     .PortOnBound "True" 
     .ClipPickedPortToBound "False" 
     .Xrange "-1000", "1000" 
     .Yrange "-1000", "1000" 
     .Zrange "-1362.6929909091", "-1362.6929909091" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Create 
End With

'@ define boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Boundary
     .Xmin "periodic" 
     .Xmax "periodic" 
     .Ymin "periodic" 
     .Ymax "periodic" 
     .Zmin "expanded open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .ApplyInAllDirectionsThermal "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
     .XPeriodicShift "0.0" 
     .YPeriodicShift "0.0" 
     .ZPeriodicShift "0.0" 
     .PeriodicUseConstantAngles "False" 
End With

'@ delete port: port2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Port.Delete "2"

'@ modify port: 1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Port 
     .Reset 
     .LoadContentForModify "1" 
     .Label "" 
     .NumberOfModes "1" 
     .AdjustPolarization "True" 
     .PolarizationAngle "90" 
     .ReferencePlaneDistance "0" 
     .TextSize "50" 
     .Coordinates "Full" 
     .Orientation "zmax" 
     .PortOnBound "True" 
     .ClipPickedPortToBound "False" 
     .Xrange "-1000", "1000" 
     .Yrange "-1000", "1000" 
     .Zrange "1712.6929909091", "1712.6929909091" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Shield "none" 
     .Modify 
End With

'@ define boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Boundary
     .Xmin "periodic" 
     .Xmax "periodic" 
     .Ymin "periodic" 
     .Ymax "periodic" 
     .Zmin "open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .ApplyInAllDirectionsThermal "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
     .XPeriodicShift "0.0" 
     .YPeriodicShift "0.0" 
     .ZPeriodicShift "0.0" 
     .PeriodicUseConstantAngles "False" 
End With

'@ define frequency range

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solver.FrequencyRange "30", "80"

'@ change solver type

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
ChangeSolverType "HF Time Domain"

'@ define time domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Mesh.SetCreator "High Frequency" 
With Solver 
     .Method "Hexahedral"
     .CalculationType "TD-S"
     .StimulationPort "1"
     .StimulationMode "1"
     .SteadyStateLimit "-60"
     .MeshAdaption "False"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ change solver type

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
ChangeSolverType "HF Frequency Domain"

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Mesh.SetCreator "High Frequency" 
With FDSolver
     .Reset 
     .SetMethod "Tetrahedral", "General purpose" 
     .OrderTet "Second" 
     .OrderSrf "First" 
     .Stimulation "All", "All" 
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
     .SetNumberOfResultDataSamples "201" 
     .SweepWeightEvanescent "1.0" 
     .AccuracyROM "1e-4" 
     .AddSampleInterval "30", "80", "51", "Equidistant", "True" 
     .AddInactiveSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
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
     .OldRCSSweepDefintion "True" 
     .SetAccuracySetting "Custom" 
     .CalculateSParaforFieldsources "True" 
End With

'@ define boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Boundary
     .Xmin "electric" 
     .Xmax "electric" 
     .Ymin "magnetic" 
     .Ymax "magnetic" 
     .Zmin "open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .ApplyInAllDirectionsThermal "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
End With

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "4" 
     .Set "StepsPerWaveFar", "4" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ define boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Boundary
     .Xmin "unit cell" 
     .Xmax "unit cell" 
     .Ymin "unit cell" 
     .Ymax "unit cell" 
     .Zmin "open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .ApplyInAllDirectionsThermal "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
     .XPeriodicShift "0.0" 
     .YPeriodicShift "0.0" 
     .ZPeriodicShift "0.0" 
     .PeriodicUseConstantAngles "False" 
     .SetPeriodicBoundaryAngles "0.0", "0.0" 
     .SetPeriodicBoundaryAnglesDirection "outward" 
     .UnitCellFitToBoundingBox "True" 
     .UnitCellDs1 "0.0" 
     .UnitCellDs2 "0.0" 
     .UnitCellAngle "90.0" 
End With

'@ delete port: port1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Port.Delete "1"

'@ define Floquet port boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With FloquetPort
     .Reset
     .SetDialogTheta "0" 
     .SetDialogPhi "0" 
     .SetPolarizationIndependentOfScanAnglePhi "0.0", "False"  
     .SetSortCode "+beta/pw" 
     .SetCustomizedListFlag "False" 
     .Port "Zmin" 
     .SetNumberOfModesConsidered "2" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "True" 
     .Port "Zmax" 
     .SetNumberOfModesConsidered "1" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "False" 
End With

'@ define boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Boundary
     .Xmin "unit cell" 
     .Xmax "unit cell" 
     .Ymin "unit cell" 
     .Ymax "unit cell" 
     .Zmin "expanded open" 
     .Zmax "expanded open" 
     .Xsymmetry "none" 
     .Ysymmetry "none" 
     .Zsymmetry "none" 
     .XminThermal "isothermal" 
     .XmaxThermal "isothermal" 
     .YminThermal "isothermal" 
     .YmaxThermal "isothermal" 
     .ZminThermal "isothermal" 
     .ZmaxThermal "isothermal" 
     .XsymmetryThermal "none" 
     .YsymmetryThermal "none" 
     .ZsymmetryThermal "none" 
     .ApplyInAllDirections "False" 
     .ApplyInAllDirectionsThermal "False" 
     .XminTemperature "" 
     .XminTemperatureType "None" 
     .XmaxTemperature "" 
     .XmaxTemperatureType "None" 
     .YminTemperature "" 
     .YminTemperatureType "None" 
     .YmaxTemperature "" 
     .YmaxTemperatureType "None" 
     .ZminTemperature "" 
     .ZminTemperatureType "None" 
     .ZmaxTemperature "" 
     .ZmaxTemperatureType "None" 
     .XPeriodicShift "0.0" 
     .YPeriodicShift "0.0" 
     .ZPeriodicShift "0.0" 
     .PeriodicUseConstantAngles "False" 
     .SetPeriodicBoundaryAngles "0.0", "0.0" 
     .SetPeriodicBoundaryAnglesDirection "outward" 
     .UnitCellFitToBoundingBox "True" 
     .UnitCellDs1 "0.0" 
     .UnitCellDs2 "0.0" 
     .UnitCellAngle "90.0" 
End With

'@ define Floquet port boundaries

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With FloquetPort
     .Reset
     .SetDialogTheta "0" 
     .SetDialogPhi "0" 
     .SetPolarizationIndependentOfScanAnglePhi "0.0", "False"  
     .SetSortCode "+beta/pw" 
     .SetCustomizedListFlag "False" 
     .Port "Zmin" 
     .SetNumberOfModesConsidered "2" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "False" 
     .Port "Zmax" 
     .SetNumberOfModesConsidered "2" 
     .SetDistanceToReferencePlane "0.0" 
     .SetUseCircularPolarization "False" 
End With

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Mesh.SetCreator "High Frequency" 
With FDSolver
     .Reset 
     .SetMethod "Tetrahedral", "General purpose" 
     .OrderTet "Second" 
     .OrderSrf "First" 
     .Stimulation "All+Floquet", "All" 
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
     .SetNumberOfResultDataSamples "201" 
     .SweepWeightEvanescent "1.0" 
     .AccuracyROM "1e-4" 
     .AddSampleInterval "30", "80", "51", "Equidistant", "True" 
     .AddInactiveSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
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
     .OldRCSSweepDefintion "True" 
     .SetAccuracySetting "Custom" 
     .CalculateSParaforFieldsources "True" 
End With

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "4" 
     .Set "StepsPerWaveFar", "4" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ delete parsweep parameter: Sequence 1:d

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "d" 
End With

'@ add parsweep parameter: Sequence 1:w1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "w1", "100", "300", "3", "False" 
End With

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "4" 
     .Set "StepsPerWaveFar", "4" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ delete parsweep parameter: Sequence 1:w1

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "w1" 
End With

'@ add parsweep parameter: Sequence 1:local_angle

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "local_angle", "30", "90", "3", "False" 
End With

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "6" 
     .Set "StepsPerWaveFar", "6" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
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
     .SetNumberOfResultDataSamples "201" 
     .SweepWeightEvanescent "1.0" 
     .AccuracyROM "1e-4" 
     .AddSampleInterval "30", "80", "51", "Equidistant", "True" 
     .AddInactiveSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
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
     .OldRCSSweepDefintion "True" 
     .SetAccuracySetting "Custom" 
     .CalculateSParaforFieldsources "True" 
End With

'@ define frequency range

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solver.FrequencyRange "40", "100"

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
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
     .SetNumberOfResultDataSamples "201" 
     .SweepWeightEvanescent "1.0" 
     .AccuracyROM "1e-4" 
     .AddSampleInterval "40", "100", "61", "Automatic", "True" 
     .AddInactiveSampleInterval "", "", "", "Automatic", "False" 
     .MPIParallelization "False"
     .UseDistributedComputing "False"
     .NetworkComputingStrategy "RunRemote"
     .NetworkComputingJobCount "3"
     .LimitCPUs "True"
     .MaxCPUs "8"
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
     .OldRCSSweepDefintion "True" 
     .SetAccuracySetting "Custom" 
     .CalculateSParaforFieldsources "True" 
End With

'@ delete parsweep parameter: Sequence 1:local_angle

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .DeleteParameter "Sequence 1", "local_angle" 
End With

'@ add parsweep parameter: Sequence 1:w2

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With ParameterSweep
     .AddParameter_Samples "Sequence 1", "w2", "100", "300", "3", "False" 
End With

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "6" 
     .Set "StepsPerWaveFar", "6" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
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
     .AddSampleInterval "40", "100", "61", "Automatic", "True" 
     .AddSampleInterval "", "", "", "Automatic", "False" 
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

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "6" 
     .Set "StepsPerWaveFar", "6" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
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
     .AddSampleInterval "40", "100", "61", "Automatic", "True" 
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

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "6" 
     .Set "StepsPerWaveFar", "6" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ define frequency domain solver parameters

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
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

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "6" 
     .Set "StepsPerWaveFar", "6" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ create group: meshgroup7

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.Add "meshgroup7", "mesh"

'@ set local mesh properties for: meshgroup7

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With MeshSettings
     With .ItemMeshSettings ("group$meshgroup7")
          .SetMeshType "Tet"
          .Set "LayerStackup", "Automatic"
          .Set "MaterialIndependent", 0
          .Set "OctreeSizeFaces", "0"
          .Set "PatchIndependent", 0
          .Set "Size", "100"
     End With
End With

'@ add items to group: "meshgroup7"

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Group.AddItem "solid$component1:solid3", "meshgroup7"

'@ set mesh properties (Tetrahedral)

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Mesh 
     .MeshType "Tetrahedral" 
     .SetCreator "High Frequency"
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "Version", 1%
     'MAX CELL - WAVELENGTH REFINEMENT 
     .Set "StepsPerWaveNear", "6" 
     .Set "StepsPerWaveFar", "6" 
     .Set "PhaseErrorNear", "0.02" 
     .Set "PhaseErrorFar", "0.02" 
     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
     'MAX CELL - GEOMETRY REFINEMENT 
     .Set "StepsPerBoxNear", "10" 
     .Set "StepsPerBoxFar", "1" 
     .Set "ModelBoxDescrNear", "maxedge" 
     .Set "ModelBoxDescrFar", "maxedge" 
     'MIN CELL 
     .Set "UseRatioLimit", "0" 
     .Set "RatioLimit", "100" 
     .Set "MinStep", "0" 
     'MESHING METHOD 
     .SetMeshType "Unstr" 
     .Set "Method", "0" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "CurvatureOrder", "1" 
     .Set "CurvatureOrderPolicy", "off" 
     .Set "CurvRefinementControl", "NormalTolerance" 
     .Set "NormalTolerance", "22.5" 
     .Set "SrfMeshGradation", "2" 
     .Set "SrfMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "UseMaterials",  "1" 
End With 
With MeshSettings 
     .SetMeshType "Tet" 
     .Set "UseAnisoCurveRefinement", "1" 
     .Set "UseSameSrfAndVolMeshGradation", "1" 
     .Set "VolMeshGradation", "2" 
     .Set "VolMeshOptimization", "1" 
End With 
With MeshSettings 
     .SetMeshType "Unstr" 
     .Set "SmallFeatureSize", "0" 
     .Set "CoincidenceTolerance", "1e-006" 
     .Set "SelfIntersectionCheck", "1" 
     .Set "OptimizeForPlanarStructures", "0" 
End With 
With Mesh 
     .SetParallelMesherMode "Tet", "maximum" 
     .SetMaxParallelMesherThreads "Tet", "1" 
End With

'@ delete shape: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid3"

'@ define brick: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "mwgold" 
     .Xrange "-300", "300" 
     .Yrange "-300", "300" 
     .Zrange "0", "50" 
     .Create
End With

'@ delete shape: component1:solid3

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Solid.Delete "component1:solid3"

'@ clear picks

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Pick.ClearAllPicks

'@ pick end point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
Pick.PickEndpointFromId "component1:solid2", "3"

'@ align wcs with point

'[VERSION]2015.0|24.0.2|20150116[/VERSION]
WCS.AlignWCSWithSelected "Point"

''@ boolean add shapes: component2:solid1, component2:solid10
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid10"
'
''@ boolean add shapes: component2:solid1, component2:solid100
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid100"
'
''@ boolean add shapes: component2:solid1, component2:solid101
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid101"
'
''@ boolean add shapes: component2:solid1, component2:solid102
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid102"
'
''@ boolean add shapes: component2:solid1, component2:solid103
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid103"
'
''@ boolean add shapes: component2:solid1, component2:solid104
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid104"
'
''@ boolean add shapes: component2:solid1, component2:solid105
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid105"
'
''@ boolean add shapes: component2:solid1, component2:solid106
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid106"
'
''@ boolean add shapes: component2:solid1, component2:solid107
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid107"
'
''@ boolean add shapes: component2:solid1, component2:solid108
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid108"
'
''@ boolean add shapes: component2:solid1, component2:solid109
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid109"
'
''@ boolean add shapes: component2:solid1, component2:solid11
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid11"
'
''@ boolean add shapes: component2:solid1, component2:solid110
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid110"
'
''@ boolean add shapes: component2:solid1, component2:solid111
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid111"
'
''@ boolean add shapes: component2:solid1, component2:solid112
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid112"
'
''@ boolean add shapes: component2:solid1, component2:solid113
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid113"
'
''@ boolean add shapes: component2:solid1, component2:solid114
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid114"
'
''@ boolean add shapes: component2:solid1, component2:solid115
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid115"
'
''@ boolean add shapes: component2:solid1, component2:solid116
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid116"
'
''@ boolean add shapes: component2:solid1, component2:solid117
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid117"
'
''@ boolean add shapes: component2:solid1, component2:solid118
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid118"
'
''@ boolean add shapes: component2:solid1, component2:solid119
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid119"
'
''@ boolean add shapes: component2:solid1, component2:solid12
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid12"
'
''@ boolean add shapes: component2:solid1, component2:solid120
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid120"
'
''@ boolean add shapes: component2:solid1, component2:solid121
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid121"
'
''@ boolean add shapes: component2:solid1, component2:solid122
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid122"
'
''@ boolean add shapes: component2:solid1, component2:solid123
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid123"
'
''@ boolean add shapes: component2:solid1, component2:solid124
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid124"
'
''@ boolean add shapes: component2:solid1, component2:solid125
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid125"
'
''@ boolean add shapes: component2:solid1, component2:solid126
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid126"
'
''@ boolean add shapes: component2:solid1, component2:solid127
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid127"
'
''@ boolean add shapes: component2:solid1, component2:solid128
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid128"
'
''@ boolean add shapes: component2:solid1, component2:solid129
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid129"
'
''@ boolean add shapes: component2:solid1, component2:solid13
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid13"
'
''@ boolean add shapes: component2:solid1, component2:solid130
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid130"
'
''@ boolean add shapes: component2:solid1, component2:solid131
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid131"
'
''@ boolean add shapes: component2:solid1, component2:solid132
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid132"
'
''@ boolean add shapes: component2:solid1, component2:solid133
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid133"
'
''@ boolean add shapes: component2:solid1, component2:solid134
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid134"
'
''@ boolean add shapes: component2:solid1, component2:solid135
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid135"
'
''@ boolean add shapes: component2:solid1, component2:solid136
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid136"
'
''@ boolean add shapes: component2:solid1, component2:solid137
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid137"
'
''@ boolean add shapes: component2:solid1, component2:solid138
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid138"
'
''@ boolean add shapes: component2:solid1, component2:solid139
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid139"
'
''@ boolean add shapes: component2:solid1, component2:solid14
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid14"
'
''@ boolean add shapes: component2:solid1, component2:solid140
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid140"
'
''@ boolean add shapes: component2:solid1, component2:solid141
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid141"
'
''@ boolean add shapes: component2:solid1, component2:solid142
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid142"
'
''@ boolean add shapes: component2:solid1, component2:solid143
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid143"
'
''@ boolean add shapes: component2:solid1, component2:solid144
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid144"
'
''@ boolean add shapes: component2:solid1, component2:solid145
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid145"
'
''@ boolean add shapes: component2:solid1, component2:solid146
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid146"
'
''@ boolean add shapes: component2:solid1, component2:solid147
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid147"
'
''@ boolean add shapes: component2:solid1, component2:solid148
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid148"
'
''@ boolean add shapes: component2:solid1, component2:solid149
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid149"
'
''@ boolean add shapes: component2:solid1, component2:solid15
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid15"
'
''@ boolean add shapes: component2:solid1, component2:solid150
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid150"
'
''@ boolean add shapes: component2:solid1, component2:solid151
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid151"
'
''@ boolean add shapes: component2:solid1, component2:solid152
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid152"
'
''@ boolean add shapes: component2:solid1, component2:solid153
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid153"
'
''@ boolean add shapes: component2:solid1, component2:solid154
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid154"
'
''@ boolean add shapes: component2:solid1, component2:solid155
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid155"
'
''@ boolean add shapes: component2:solid1, component2:solid156
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid156"
'
''@ boolean add shapes: component2:solid1, component2:solid157
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid157"
'
''@ boolean add shapes: component2:solid1, component2:solid158
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid158"
'
''@ boolean add shapes: component2:solid1, component2:solid159
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid159"
'
''@ boolean add shapes: component2:solid1, component2:solid16
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid16"
'
''@ boolean add shapes: component2:solid1, component2:solid160
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid160"
'
''@ boolean add shapes: component2:solid1, component2:solid161
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid161"
'
''@ boolean add shapes: component2:solid1, component2:solid162
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid162"
'
''@ boolean add shapes: component2:solid1, component2:solid163
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid163"
'
''@ boolean add shapes: component2:solid1, component2:solid164
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid164"
'
''@ boolean add shapes: component2:solid1, component2:solid165
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid165"
'
''@ boolean add shapes: component2:solid1, component2:solid166
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid166"
'
''@ boolean add shapes: component2:solid1, component2:solid167
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid167"
'
''@ boolean add shapes: component2:solid1, component2:solid168
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid168"
'
''@ boolean add shapes: component2:solid1, component2:solid169
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid169"
'
''@ boolean add shapes: component2:solid1, component2:solid17
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid17"
'
''@ boolean add shapes: component2:solid1, component2:solid170
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid170"
'
''@ boolean add shapes: component2:solid1, component2:solid171
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid171"
'
''@ boolean add shapes: component2:solid1, component2:solid172
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid172"
'
''@ boolean add shapes: component2:solid1, component2:solid173
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid173"
'
''@ boolean add shapes: component2:solid1, component2:solid174
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid174"
'
''@ boolean add shapes: component2:solid1, component2:solid175
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid175"
'
''@ boolean add shapes: component2:solid1, component2:solid176
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid176"
'
''@ boolean add shapes: component2:solid1, component2:solid177
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid177"
'
''@ boolean add shapes: component2:solid1, component2:solid178
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid178"
'
''@ boolean add shapes: component2:solid1, component2:solid179
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid179"
'
''@ boolean add shapes: component2:solid1, component2:solid18
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid18"
'
''@ boolean add shapes: component2:solid1, component2:solid180
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid180"
'
''@ boolean add shapes: component2:solid1, component2:solid181
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid181"
'
''@ boolean add shapes: component2:solid1, component2:solid182
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid182"
'
''@ boolean add shapes: component2:solid1, component2:solid183
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid183"
'
''@ boolean add shapes: component2:solid1, component2:solid184
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid184"
'
''@ boolean add shapes: component2:solid1, component2:solid185
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid185"
'
''@ boolean add shapes: component2:solid1, component2:solid186
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid186"
'
''@ boolean add shapes: component2:solid1, component2:solid187
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid187"
'
''@ boolean add shapes: component2:solid1, component2:solid188
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid188"
'
''@ boolean add shapes: component2:solid1, component2:solid189
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid189"
'
''@ boolean add shapes: component2:solid1, component2:solid19
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid19"
'
''@ boolean add shapes: component2:solid1, component2:solid190
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid190"
'
''@ boolean add shapes: component2:solid1, component2:solid191
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid191"
'
''@ boolean add shapes: component2:solid1, component2:solid192
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid192"
'
''@ boolean add shapes: component2:solid1, component2:solid193
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid193"
'
''@ boolean add shapes: component2:solid1, component2:solid194
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid194"
'
''@ boolean add shapes: component2:solid1, component2:solid195
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid195"
'
''@ boolean add shapes: component2:solid1, component2:solid196
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid196"
'
''@ boolean add shapes: component2:solid1, component2:solid197
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid197"
'
''@ boolean add shapes: component2:solid1, component2:solid198
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid198"
'
''@ boolean add shapes: component2:solid1, component2:solid199
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid199"
'
''@ boolean add shapes: component2:solid1, component2:solid2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid2"
'
''@ boolean add shapes: component2:solid1, component2:solid20
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid20"
'
''@ boolean add shapes: component2:solid1, component2:solid200
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid200"
'
''@ boolean add shapes: component2:solid1, component2:solid201
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid201"
'
''@ boolean add shapes: component2:solid1, component2:solid202
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid202"
'
''@ boolean add shapes: component2:solid1, component2:solid203
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid203"
'
''@ boolean add shapes: component2:solid1, component2:solid204
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid204"
'
''@ boolean add shapes: component2:solid1, component2:solid205
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid205"
'
''@ boolean add shapes: component2:solid1, component2:solid206
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid206"
'
''@ boolean add shapes: component2:solid1, component2:solid207
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid207"
'
''@ boolean add shapes: component2:solid1, component2:solid208
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid208"
'
''@ boolean add shapes: component2:solid1, component2:solid209
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid209"
'
''@ boolean add shapes: component2:solid1, component2:solid21
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid21"
'
''@ boolean add shapes: component2:solid1, component2:solid210
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid210"
'
''@ boolean add shapes: component2:solid1, component2:solid211
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid211"
'
''@ boolean add shapes: component2:solid1, component2:solid212
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid212"
'
''@ boolean add shapes: component2:solid1, component2:solid213
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid213"
'
''@ boolean add shapes: component2:solid1, component2:solid214
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid214"
'
''@ boolean add shapes: component2:solid1, component2:solid215
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid215"
'
''@ boolean add shapes: component2:solid1, component2:solid216
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid216"
'
''@ boolean add shapes: component2:solid1, component2:solid217
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid217"
'
''@ boolean add shapes: component2:solid1, component2:solid218
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid218"
'
''@ boolean add shapes: component2:solid1, component2:solid219
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid219"
'
''@ boolean add shapes: component2:solid1, component2:solid22
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid22"
'
''@ boolean add shapes: component2:solid1, component2:solid220
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid220"
'
''@ boolean add shapes: component2:solid1, component2:solid221
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid221"
'
''@ boolean add shapes: component2:solid1, component2:solid222
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid222"
'
''@ boolean add shapes: component2:solid1, component2:solid223
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid223"
'
''@ boolean add shapes: component2:solid1, component2:solid224
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid224"
'
''@ boolean add shapes: component2:solid1, component2:solid225
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid225"
'
''@ boolean add shapes: component2:solid1, component2:solid226
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid226"
'
''@ boolean add shapes: component2:solid1, component2:solid227
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid227"
'
''@ boolean add shapes: component2:solid1, component2:solid228
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid228"
'
''@ boolean add shapes: component2:solid1, component2:solid229
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid229"
'
''@ boolean add shapes: component2:solid1, component2:solid23
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid23"
'
''@ boolean add shapes: component2:solid1, component2:solid230
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid230"
'
''@ boolean add shapes: component2:solid1, component2:solid231
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid231"
'
''@ boolean add shapes: component2:solid1, component2:solid232
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid232"
'
''@ boolean add shapes: component2:solid1, component2:solid233
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid233"
'
''@ boolean add shapes: component2:solid1, component2:solid234
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid234"
'
''@ boolean add shapes: component2:solid1, component2:solid235
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid235"
'
''@ boolean add shapes: component2:solid1, component2:solid236
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid236"
'
''@ boolean add shapes: component2:solid1, component2:solid237
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid237"
'
''@ boolean add shapes: component2:solid1, component2:solid238
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid238"
'
''@ boolean add shapes: component2:solid1, component2:solid239
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid239"
'
''@ boolean add shapes: component2:solid1, component2:solid24
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid24"
'
''@ boolean add shapes: component2:solid1, component2:solid240
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid240"
'
''@ boolean add shapes: component2:solid1, component2:solid241
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid241"
'
''@ boolean add shapes: component2:solid1, component2:solid242
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid242"
'
''@ boolean add shapes: component2:solid1, component2:solid243
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid243"
'
''@ boolean add shapes: component2:solid1, component2:solid244
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid244"
'
''@ boolean add shapes: component2:solid1, component2:solid245
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid245"
'
''@ boolean add shapes: component2:solid1, component2:solid246
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid246"
'
''@ boolean add shapes: component2:solid1, component2:solid247
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid247"
'
''@ boolean add shapes: component2:solid1, component2:solid248
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid248"
'
''@ boolean add shapes: component2:solid1, component2:solid249
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid249"
'
''@ boolean add shapes: component2:solid1, component2:solid25
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid25"
'
''@ boolean add shapes: component2:solid1, component2:solid250
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid250"
'
''@ boolean add shapes: component2:solid1, component2:solid251
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid251"
'
''@ boolean add shapes: component2:solid1, component2:solid252
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid252"
'
''@ boolean add shapes: component2:solid1, component2:solid253
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid253"
'
''@ boolean add shapes: component2:solid1, component2:solid254
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid254"
'
''@ boolean add shapes: component2:solid1, component2:solid255
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid255"
'
''@ boolean add shapes: component2:solid1, component2:solid256
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid256"
'
''@ boolean add shapes: component2:solid1, component2:solid257
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid257"
'
''@ boolean add shapes: component2:solid1, component2:solid258
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid258"
'
''@ boolean add shapes: component2:solid1, component2:solid259
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid259"
'
''@ boolean add shapes: component2:solid1, component2:solid26
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid26"
'
''@ boolean add shapes: component2:solid1, component2:solid260
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid260"
'
''@ boolean add shapes: component2:solid1, component2:solid261
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid261"
'
''@ boolean add shapes: component2:solid1, component2:solid262
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid262"
'
''@ boolean add shapes: component2:solid1, component2:solid263
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid263"
'
''@ boolean add shapes: component2:solid1, component2:solid264
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid264"
'
''@ boolean add shapes: component2:solid1, component2:solid265
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid265"
'
''@ boolean add shapes: component2:solid1, component2:solid266
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid266"
'
''@ boolean add shapes: component2:solid1, component2:solid267
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid267"
'
''@ boolean add shapes: component2:solid1, component2:solid268
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid268"
'
''@ boolean add shapes: component2:solid1, component2:solid269
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid269"
'
''@ boolean add shapes: component2:solid1, component2:solid27
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid27"
'
''@ boolean add shapes: component2:solid1, component2:solid270
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid270"
'
''@ boolean add shapes: component2:solid1, component2:solid271
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid271"
'
''@ boolean add shapes: component2:solid1, component2:solid272
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid272"
'
''@ boolean add shapes: component2:solid1, component2:solid273
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid273"
'
''@ boolean add shapes: component2:solid1, component2:solid274
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid274"
'
''@ boolean add shapes: component2:solid1, component2:solid275
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid275"
'
''@ boolean add shapes: component2:solid1, component2:solid276
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid276"
'
''@ boolean add shapes: component2:solid1, component2:solid277
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid277"
'
''@ boolean add shapes: component2:solid1, component2:solid278
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid278"
'
''@ boolean add shapes: component2:solid1, component2:solid279
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid279"
'
''@ boolean add shapes: component2:solid1, component2:solid28
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid28"
'
''@ boolean add shapes: component2:solid1, component2:solid280
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid280"
'
''@ boolean add shapes: component2:solid1, component2:solid281
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid281"
'
''@ boolean add shapes: component2:solid1, component2:solid282
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid282"
'
''@ boolean add shapes: component2:solid1, component2:solid283
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid283"
'
''@ boolean add shapes: component2:solid1, component2:solid284
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid284"
'
''@ boolean add shapes: component2:solid1, component2:solid285
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid285"
'
''@ boolean add shapes: component2:solid1, component2:solid286
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid286"
'
''@ boolean add shapes: component2:solid1, component2:solid287
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid287"
'
''@ boolean add shapes: component2:solid1, component2:solid288
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid288"
'
''@ boolean add shapes: component2:solid1, component2:solid289
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid289"
'
''@ boolean add shapes: component2:solid1, component2:solid29
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid29"
'
''@ boolean add shapes: component2:solid1, component2:solid290
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid290"
'
''@ boolean add shapes: component2:solid1, component2:solid291
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid291"
'
''@ boolean add shapes: component2:solid1, component2:solid292
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid292"
'
''@ boolean add shapes: component2:solid1, component2:solid293
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid293"
'
''@ boolean add shapes: component2:solid1, component2:solid294
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid294"
'
''@ boolean add shapes: component2:solid1, component2:solid295
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid295"
'
''@ boolean add shapes: component2:solid1, component2:solid296
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid296"
'
''@ boolean add shapes: component2:solid1, component2:solid297
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid297"
'
''@ boolean add shapes: component2:solid1, component2:solid298
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid298"
'
''@ boolean add shapes: component2:solid1, component2:solid299
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid299"
'
''@ boolean add shapes: component2:solid1, component2:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid3"
'
''@ boolean add shapes: component2:solid1, component2:solid30
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid30"
'
''@ boolean add shapes: component2:solid1, component2:solid300
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid300"
'
''@ boolean add shapes: component2:solid1, component2:solid301
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid301"
'
''@ boolean add shapes: component2:solid1, component2:solid302
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid302"
'
''@ boolean add shapes: component2:solid1, component2:solid303
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid303"
'
''@ boolean add shapes: component2:solid1, component2:solid304
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid304"
'
''@ boolean add shapes: component2:solid1, component2:solid305
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid305"
'
''@ boolean add shapes: component2:solid1, component2:solid306
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid306"
'
''@ boolean add shapes: component2:solid1, component2:solid307
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid307"
'
''@ boolean add shapes: component2:solid1, component2:solid308
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid308"
'
''@ boolean add shapes: component2:solid1, component2:solid309
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid309"
'
''@ boolean add shapes: component2:solid1, component2:solid31
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid31"
'
''@ boolean add shapes: component2:solid1, component2:solid310
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid310"
'
''@ boolean add shapes: component2:solid1, component2:solid311
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid311"
'
''@ boolean add shapes: component2:solid1, component2:solid312
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid312"
'
''@ boolean add shapes: component2:solid1, component2:solid313
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid313"
'
''@ boolean add shapes: component2:solid1, component2:solid314
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid314"
'
''@ boolean add shapes: component2:solid1, component2:solid315
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid315"
'
''@ boolean add shapes: component2:solid1, component2:solid316
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid316"
'
''@ boolean add shapes: component2:solid1, component2:solid317
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid317"
'
''@ boolean add shapes: component2:solid1, component2:solid318
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid318"
'
''@ boolean add shapes: component2:solid1, component2:solid319
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid319"
'
''@ boolean add shapes: component2:solid1, component2:solid32
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid32"
'
''@ boolean add shapes: component2:solid1, component2:solid320
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid320"
'
''@ boolean add shapes: component2:solid1, component2:solid321
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid321"
'
''@ boolean add shapes: component2:solid1, component2:solid322
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid322"
'
''@ boolean add shapes: component2:solid1, component2:solid323
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid323"
'
''@ boolean add shapes: component2:solid1, component2:solid324
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid324"
'
''@ boolean add shapes: component2:solid1, component2:solid325
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid325"
'
''@ boolean add shapes: component2:solid1, component2:solid326
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid326"
'
''@ boolean add shapes: component2:solid1, component2:solid327
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid327"
'
''@ boolean add shapes: component2:solid1, component2:solid328
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid328"
'
''@ boolean add shapes: component2:solid1, component2:solid329
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid329"
'
''@ boolean add shapes: component2:solid1, component2:solid33
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid33"
'
''@ boolean add shapes: component2:solid1, component2:solid330
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid330"
'
''@ boolean add shapes: component2:solid1, component2:solid331
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid331"
'
''@ boolean add shapes: component2:solid1, component2:solid332
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid332"
'
''@ boolean add shapes: component2:solid1, component2:solid333
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid333"
'
''@ boolean add shapes: component2:solid1, component2:solid334
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid334"
'
''@ boolean add shapes: component2:solid1, component2:solid335
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid335"
'
''@ boolean add shapes: component2:solid1, component2:solid336
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid336"
'
''@ boolean add shapes: component2:solid1, component2:solid337
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid337"
'
''@ boolean add shapes: component2:solid1, component2:solid338
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid338"
'
''@ boolean add shapes: component2:solid1, component2:solid339
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid339"
'
''@ boolean add shapes: component2:solid1, component2:solid34
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid34"
'
''@ boolean add shapes: component2:solid1, component2:solid340
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid340"
'
''@ boolean add shapes: component2:solid1, component2:solid341
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid341"
'
''@ boolean add shapes: component2:solid1, component2:solid342
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid342"
'
''@ boolean add shapes: component2:solid1, component2:solid343
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid343"
'
''@ boolean add shapes: component2:solid1, component2:solid344
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid344"
'
''@ boolean add shapes: component2:solid1, component2:solid345
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid345"
'
''@ boolean add shapes: component2:solid1, component2:solid346
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid346"
'
''@ boolean add shapes: component2:solid1, component2:solid347
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid347"
'
''@ boolean add shapes: component2:solid1, component2:solid348
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid348"
'
''@ boolean add shapes: component2:solid1, component2:solid349
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid349"
'
''@ boolean add shapes: component2:solid1, component2:solid35
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid35"
'
''@ boolean add shapes: component2:solid1, component2:solid350
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid350"
'
''@ boolean add shapes: component2:solid1, component2:solid351
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid351"
'
''@ boolean add shapes: component2:solid1, component2:solid352
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid352"
'
''@ boolean add shapes: component2:solid1, component2:solid353
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid353"
'
''@ boolean add shapes: component2:solid1, component2:solid354
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid354"
'
''@ boolean add shapes: component2:solid1, component2:solid355
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid355"
'
''@ boolean add shapes: component2:solid1, component2:solid356
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid356"
'
''@ boolean add shapes: component2:solid1, component2:solid357
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid357"
'
''@ boolean add shapes: component2:solid1, component2:solid358
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid358"
'
''@ boolean add shapes: component2:solid1, component2:solid359
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid359"
'
''@ boolean add shapes: component2:solid1, component2:solid36
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid36"
'
''@ boolean add shapes: component2:solid1, component2:solid360
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid360"
'
''@ boolean add shapes: component2:solid1, component2:solid361
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid361"
'
''@ boolean add shapes: component2:solid1, component2:solid362
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid362"
'
''@ boolean add shapes: component2:solid1, component2:solid363
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid363"
'
''@ boolean add shapes: component2:solid1, component2:solid364
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid364"
'
''@ boolean add shapes: component2:solid1, component2:solid365
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid365"
'
''@ boolean add shapes: component2:solid1, component2:solid366
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid366"
'
''@ boolean add shapes: component2:solid1, component2:solid367
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid367"
'
''@ boolean add shapes: component2:solid1, component2:solid368
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid368"
'
''@ boolean add shapes: component2:solid1, component2:solid369
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid369"
'
''@ boolean add shapes: component2:solid1, component2:solid37
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid37"
'
''@ boolean add shapes: component2:solid1, component2:solid370
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid370"
'
''@ boolean add shapes: component2:solid1, component2:solid371
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid371"
'
''@ boolean add shapes: component2:solid1, component2:solid372
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid372"
'
''@ boolean add shapes: component2:solid1, component2:solid373
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid373"
'
''@ boolean add shapes: component2:solid1, component2:solid374
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid374"
'
''@ boolean add shapes: component2:solid1, component2:solid375
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid375"
'
''@ boolean add shapes: component2:solid1, component2:solid376
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid376"
'
''@ boolean add shapes: component2:solid1, component2:solid377
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid377"
'
''@ boolean add shapes: component2:solid1, component2:solid378
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid378"
'
''@ boolean add shapes: component2:solid1, component2:solid379
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid379"
'
''@ boolean add shapes: component2:solid1, component2:solid38
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid38"
'
''@ boolean add shapes: component2:solid1, component2:solid380
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid380"
'
''@ boolean add shapes: component2:solid1, component2:solid381
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid381"
'
''@ boolean add shapes: component2:solid1, component2:solid382
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid382"
'
''@ boolean add shapes: component2:solid1, component2:solid383
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid383"
'
''@ boolean add shapes: component2:solid1, component2:solid384
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid384"
'
''@ boolean add shapes: component2:solid1, component2:solid385
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid385"
'
''@ boolean add shapes: component2:solid1, component2:solid386
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid386"
'
''@ boolean add shapes: component2:solid1, component2:solid387
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid387"
'
''@ boolean add shapes: component2:solid1, component2:solid388
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid388"
'
''@ boolean add shapes: component2:solid1, component2:solid389
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid389"
'
''@ boolean add shapes: component2:solid1, component2:solid39
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid39"
'
''@ boolean add shapes: component2:solid1, component2:solid390
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid390"
'
''@ boolean add shapes: component2:solid1, component2:solid391
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid391"
'
''@ boolean add shapes: component2:solid1, component2:solid392
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid392"
'
''@ boolean add shapes: component2:solid1, component2:solid393
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid393"
'
''@ boolean add shapes: component2:solid1, component2:solid394
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid394"
'
''@ boolean add shapes: component2:solid1, component2:solid395
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid395"
'
''@ boolean add shapes: component2:solid1, component2:solid396
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid396"
'
''@ boolean add shapes: component2:solid1, component2:solid397
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid397"
'
''@ boolean add shapes: component2:solid1, component2:solid398
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid398"
'
''@ boolean add shapes: component2:solid1, component2:solid399
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid399"
'
''@ boolean add shapes: component2:solid1, component2:solid4
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid4"
'
''@ boolean add shapes: component2:solid1, component2:solid40
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid40"
'
''@ boolean add shapes: component2:solid1, component2:solid400
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid400"
'
''@ boolean add shapes: component2:solid1, component2:solid401
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid401"
'
''@ boolean add shapes: component2:solid1, component2:solid402
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid402"
'
''@ boolean add shapes: component2:solid1, component2:solid403
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid403"
'
''@ boolean add shapes: component2:solid1, component2:solid404
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid404"
'
''@ boolean add shapes: component2:solid1, component2:solid405
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid405"
'
''@ boolean add shapes: component2:solid1, component2:solid406
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid406"
'
''@ boolean add shapes: component2:solid1, component2:solid407
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid407"
'
''@ boolean add shapes: component2:solid1, component2:solid408
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid408"
'
''@ boolean add shapes: component2:solid1, component2:solid409
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid409"
'
''@ boolean add shapes: component2:solid1, component2:solid41
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid41"
'
''@ boolean add shapes: component2:solid1, component2:solid410
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid410"
'
''@ boolean add shapes: component2:solid1, component2:solid411
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid411"
'
''@ boolean add shapes: component2:solid1, component2:solid412
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid412"
'
''@ boolean add shapes: component2:solid1, component2:solid413
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid413"
'
''@ boolean add shapes: component2:solid1, component2:solid414
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid414"
'
''@ boolean add shapes: component2:solid1, component2:solid415
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid415"
'
''@ boolean add shapes: component2:solid1, component2:solid416
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid416"
'
''@ boolean add shapes: component2:solid1, component2:solid417
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid417"
'
''@ boolean add shapes: component2:solid1, component2:solid418
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid418"
'
''@ boolean add shapes: component2:solid1, component2:solid419
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid419"
'
''@ boolean add shapes: component2:solid1, component2:solid42
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid42"
'
''@ boolean add shapes: component2:solid1, component2:solid420
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid420"
'
''@ boolean add shapes: component2:solid1, component2:solid421
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid421"
'
''@ boolean add shapes: component2:solid1, component2:solid422
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid422"
'
''@ boolean add shapes: component2:solid1, component2:solid423
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid423"
'
''@ boolean add shapes: component2:solid1, component2:solid424
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid424"
'
''@ boolean add shapes: component2:solid1, component2:solid425
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid425"
'
''@ boolean add shapes: component2:solid1, component2:solid426
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid426"
'
''@ boolean add shapes: component2:solid1, component2:solid427
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid427"
'
''@ boolean add shapes: component2:solid1, component2:solid428
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid428"
'
''@ boolean add shapes: component2:solid1, component2:solid429
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid429"
'
''@ boolean add shapes: component2:solid1, component2:solid43
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid43"
'
''@ boolean add shapes: component2:solid1, component2:solid430
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid430"
'
''@ boolean add shapes: component2:solid1, component2:solid431
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid431"
'
''@ boolean add shapes: component2:solid1, component2:solid432
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid432"
'
''@ boolean add shapes: component2:solid1, component2:solid433
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid433"
'
''@ boolean add shapes: component2:solid1, component2:solid434
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid434"
'
''@ boolean add shapes: component2:solid1, component2:solid435
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid435"
'
''@ boolean add shapes: component2:solid1, component2:solid436
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid436"
'
''@ boolean add shapes: component2:solid1, component2:solid437
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid437"
'
''@ boolean add shapes: component2:solid1, component2:solid438
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid438"
'
''@ boolean add shapes: component2:solid1, component2:solid439
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid439"
'
''@ boolean add shapes: component2:solid1, component2:solid44
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid44"
'
''@ boolean add shapes: component2:solid1, component2:solid440
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid440"
'
''@ boolean add shapes: component2:solid1, component2:solid441
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid441"
'
''@ boolean add shapes: component2:solid1, component2:solid442
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid442"
'
''@ boolean add shapes: component2:solid1, component2:solid443
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid443"
'
''@ boolean add shapes: component2:solid1, component2:solid444
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid444"
'
''@ boolean add shapes: component2:solid1, component2:solid445
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid445"
'
''@ boolean add shapes: component2:solid1, component2:solid446
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid446"
'
''@ boolean add shapes: component2:solid1, component2:solid447
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid447"
'
''@ boolean add shapes: component2:solid1, component2:solid448
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid448"
'
''@ boolean add shapes: component2:solid1, component2:solid449
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid449"
'
''@ boolean add shapes: component2:solid1, component2:solid45
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid45"
'
''@ boolean add shapes: component2:solid1, component2:solid450
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid450"
'
''@ boolean add shapes: component2:solid1, component2:solid451
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid451"
'
''@ boolean add shapes: component2:solid1, component2:solid452
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid452"
'
''@ boolean add shapes: component2:solid1, component2:solid453
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid453"
'
''@ boolean add shapes: component2:solid1, component2:solid454
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid454"
'
''@ boolean add shapes: component2:solid1, component2:solid455
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid455"
'
''@ boolean add shapes: component2:solid1, component2:solid456
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid456"
'
''@ boolean add shapes: component2:solid1, component2:solid457
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid457"
'
''@ boolean add shapes: component2:solid1, component2:solid458
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid458"
'
''@ boolean add shapes: component2:solid1, component2:solid459
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid459"
'
''@ boolean add shapes: component2:solid1, component2:solid46
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid46"
'
''@ boolean add shapes: component2:solid1, component2:solid460
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid460"
'
''@ boolean add shapes: component2:solid1, component2:solid461
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid461"
'
''@ boolean add shapes: component2:solid1, component2:solid462
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid462"
'
''@ boolean add shapes: component2:solid1, component2:solid463
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid463"
'
''@ boolean add shapes: component2:solid1, component2:solid464
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid464"
'
''@ boolean add shapes: component2:solid1, component2:solid465
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid465"
'
''@ boolean add shapes: component2:solid1, component2:solid466
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid466"
'
''@ boolean add shapes: component2:solid1, component2:solid467
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid467"
'
''@ boolean add shapes: component2:solid1, component2:solid468
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid468"
'
''@ boolean add shapes: component2:solid1, component2:solid469
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid469"
'
''@ boolean add shapes: component2:solid1, component2:solid47
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid47"
'
''@ boolean add shapes: component2:solid1, component2:solid470
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid470"
'
''@ boolean add shapes: component2:solid1, component2:solid471
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid471"
'
''@ boolean add shapes: component2:solid1, component2:solid472
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid472"
'
''@ boolean add shapes: component2:solid1, component2:solid473
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid473"
'
''@ boolean add shapes: component2:solid1, component2:solid474
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid474"
'
''@ boolean add shapes: component2:solid1, component2:solid475
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid475"
'
''@ boolean add shapes: component2:solid1, component2:solid476
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid476"
'
''@ boolean add shapes: component2:solid1, component2:solid477
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid477"
'
''@ boolean add shapes: component2:solid1, component2:solid478
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid478"
'
''@ boolean add shapes: component2:solid1, component2:solid479
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid479"
'
''@ boolean add shapes: component2:solid1, component2:solid48
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid48"
'
''@ boolean add shapes: component2:solid1, component2:solid480
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid480"
'
''@ boolean add shapes: component2:solid1, component2:solid481
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid481"
'
''@ boolean add shapes: component2:solid1, component2:solid482
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid482"
'
''@ boolean add shapes: component2:solid1, component2:solid483
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid483"
'
''@ boolean add shapes: component2:solid1, component2:solid484
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid484"
'
''@ boolean add shapes: component2:solid1, component2:solid485
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid485"
'
''@ boolean add shapes: component2:solid1, component2:solid486
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid486"
'
''@ boolean add shapes: component2:solid1, component2:solid487
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid487"
'
''@ boolean add shapes: component2:solid1, component2:solid488
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid488"
'
''@ boolean add shapes: component2:solid1, component2:solid489
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid489"
'
''@ boolean add shapes: component2:solid1, component2:solid49
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid49"
'
''@ boolean add shapes: component2:solid1, component2:solid490
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid490"
'
''@ boolean add shapes: component2:solid1, component2:solid491
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid491"
'
''@ boolean add shapes: component2:solid1, component2:solid492
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid492"
'
''@ boolean add shapes: component2:solid1, component2:solid493
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid493"
'
''@ boolean add shapes: component2:solid1, component2:solid494
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid494"
'
''@ boolean add shapes: component2:solid1, component2:solid495
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid495"
'
''@ boolean add shapes: component2:solid1, component2:solid496
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid496"
'
''@ boolean add shapes: component2:solid1, component2:solid497
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid497"
'
''@ boolean add shapes: component2:solid1, component2:solid498
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid498"
'
''@ boolean add shapes: component2:solid1, component2:solid499
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid499"
'
''@ boolean add shapes: component2:solid1, component2:solid5
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid5"
'
''@ boolean add shapes: component2:solid1, component2:solid50
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid50"
'
''@ boolean add shapes: component2:solid1, component2:solid500
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid500"
'
''@ boolean add shapes: component2:solid1, component2:solid501
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid501"
'
''@ boolean add shapes: component2:solid1, component2:solid502
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid502"
'
''@ boolean add shapes: component2:solid1, component2:solid503
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid503"
'
''@ boolean add shapes: component2:solid1, component2:solid504
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid504"
'
''@ boolean add shapes: component2:solid1, component2:solid505
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid505"
'
''@ boolean add shapes: component2:solid1, component2:solid506
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid506"
'
''@ boolean add shapes: component2:solid1, component2:solid507
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid507"
'
''@ boolean add shapes: component2:solid1, component2:solid508
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid508"
'
''@ boolean add shapes: component2:solid1, component2:solid51
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid51"
'
''@ boolean add shapes: component2:solid1, component2:solid52
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid52"
'
''@ boolean add shapes: component2:solid1, component2:solid53
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid53"
'
''@ boolean add shapes: component2:solid1, component2:solid54
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid54"
'
''@ boolean add shapes: component2:solid1, component2:solid55
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid55"
'
''@ boolean add shapes: component2:solid1, component2:solid56
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid56"
'
''@ boolean add shapes: component2:solid1, component2:solid57
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid57"
'
''@ boolean add shapes: component2:solid1, component2:solid58
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid58"
'
''@ boolean add shapes: component2:solid1, component2:solid59
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid59"
'
''@ boolean add shapes: component2:solid1, component2:solid6
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid6"
'
''@ boolean add shapes: component2:solid1, component2:solid60
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid60"
'
''@ boolean add shapes: component2:solid1, component2:solid61
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid61"
'
''@ boolean add shapes: component2:solid1, component2:solid62
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid62"
'
''@ boolean add shapes: component2:solid1, component2:solid63
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid63"
'
''@ boolean add shapes: component2:solid1, component2:solid64
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid64"
'
''@ boolean add shapes: component2:solid1, component2:solid65
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid65"
'
''@ boolean add shapes: component2:solid1, component2:solid66
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid66"
'
''@ boolean add shapes: component2:solid1, component2:solid67
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid67"
'
''@ boolean add shapes: component2:solid1, component2:solid68
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid68"
'
''@ boolean add shapes: component2:solid1, component2:solid69
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid69"
'
''@ boolean add shapes: component2:solid1, component2:solid7
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid7"
'
''@ boolean add shapes: component2:solid1, component2:solid70
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid70"
'
''@ boolean add shapes: component2:solid1, component2:solid71
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid71"
'
''@ boolean add shapes: component2:solid1, component2:solid72
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid72"
'
''@ boolean add shapes: component2:solid1, component2:solid73
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid73"
'
''@ boolean add shapes: component2:solid1, component2:solid74
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid74"
'
''@ boolean add shapes: component2:solid1, component2:solid75
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid75"
'
''@ boolean add shapes: component2:solid1, component2:solid76
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid76"
'
''@ boolean add shapes: component2:solid1, component2:solid77
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid77"
'
''@ boolean add shapes: component2:solid1, component2:solid78
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid78"
'
''@ boolean add shapes: component2:solid1, component2:solid79
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid79"
'
''@ boolean add shapes: component2:solid1, component2:solid8
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid8"
'
''@ boolean add shapes: component2:solid1, component2:solid80
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid80"
'
''@ boolean add shapes: component2:solid1, component2:solid81
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid81"
'
''@ boolean add shapes: component2:solid1, component2:solid82
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid82"
'
''@ boolean add shapes: component2:solid1, component2:solid83
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid83"
'
''@ boolean add shapes: component2:solid1, component2:solid84
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid84"
'
''@ boolean add shapes: component2:solid1, component2:solid85
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid85"
'
''@ boolean add shapes: component2:solid1, component2:solid86
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid86"
'
''@ boolean add shapes: component2:solid1, component2:solid87
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid87"
'
''@ boolean add shapes: component2:solid1, component2:solid88
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid88"
'
''@ boolean add shapes: component2:solid1, component2:solid89
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid89"
'
''@ boolean add shapes: component2:solid1, component2:solid9
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid9"
'
''@ boolean add shapes: component2:solid1, component2:solid90
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid90"
'
''@ boolean add shapes: component2:solid1, component2:solid91
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid91"
'
''@ boolean add shapes: component2:solid1, component2:solid92
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid92"
'
''@ boolean add shapes: component2:solid1, component2:solid93
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid93"
'
''@ boolean add shapes: component2:solid1, component2:solid94
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid94"
'
''@ boolean add shapes: component2:solid1, component2:solid95
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid95"
'
''@ boolean add shapes: component2:solid1, component2:solid96
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid96"
'
''@ boolean add shapes: component2:solid1, component2:solid97
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid97"
'
''@ boolean add shapes: component2:solid1, component2:solid98
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid98"
'
''@ boolean add shapes: component2:solid1, component2:solid99
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid99"
'
''@ create group: meshgroup8
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Group.Add "meshgroup8", "mesh"
'
''@ set local mesh properties for: meshgroup8
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With MeshSettings
'     With .ItemMeshSettings ("group$meshgroup8")
'          .SetMeshType "Tet"
'          .Set "LayerStackup", "Automatic"
'          .Set "MaterialIndependent", 0
'          .Set "OctreeSizeFaces", "0"
'          .Set "PatchIndependent", 0
'          .Set "Size", "100"
'     End With
'End With
'
''@ add items to group: "meshgroup8"
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Group.AddItem "solid$component2:solid1", "meshgroup8"
'
''@ delete component: component2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Component.Delete "component2"
'
''@ delete shape: component2:solid1
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Delete "component2:solid1"
'
''@ delete component: component2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Component.Delete "component2"
'
''@ delete shape: component1:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Delete "component1:solid3"
'
''@ delete shape: component2:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Delete "component2:solid3"
'
''@ delete shape: component1:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Delete "component1:solid3"
'
''@ define brick: component1:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With Brick
'     .Reset 
'     .Name "solid3" 
'     .Component "component1" 
'     .Material "mwgold" 
'     .Xrange "0", "100" 
'     .Yrange "0", "100" 
'     .Zrange "0", "50" 
'     .Create
'End With
'
''@ delete shape: component1:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Delete "component1:solid3"
'
''@ delete component: component2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Component.Delete "component2"
'
''@ boolean add shapes: component2:solid1, component2:solid10
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid10"
'
''@ boolean add shapes: component2:solid1, component2:solid100
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid100"
'
''@ boolean add shapes: component2:solid1, component2:solid101
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid101"
'
''@ boolean add shapes: component2:solid1, component2:solid102
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid102"
'
''@ boolean add shapes: component2:solid1, component2:solid103
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid103"
'
''@ boolean add shapes: component2:solid1, component2:solid104
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid104"
'
''@ boolean add shapes: component2:solid1, component2:solid105
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid105"
'
''@ boolean add shapes: component2:solid1, component2:solid106
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid106"
'
''@ boolean add shapes: component2:solid1, component2:solid107
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid107"
'
''@ boolean add shapes: component2:solid1, component2:solid108
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid108"
'
''@ boolean add shapes: component2:solid1, component2:solid109
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid109"
'
''@ boolean add shapes: component2:solid1, component2:solid11
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid11"
'
''@ boolean add shapes: component2:solid1, component2:solid110
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid110"
'
''@ boolean add shapes: component2:solid1, component2:solid111
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid111"
'
''@ boolean add shapes: component2:solid1, component2:solid112
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid112"
'
''@ boolean add shapes: component2:solid1, component2:solid113
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid113"
'
''@ boolean add shapes: component2:solid1, component2:solid114
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid114"
'
''@ boolean add shapes: component2:solid1, component2:solid115
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid115"
'
''@ boolean add shapes: component2:solid1, component2:solid116
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid116"
'
''@ boolean add shapes: component2:solid1, component2:solid117
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid117"
'
''@ boolean add shapes: component2:solid1, component2:solid118
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid118"
'
''@ boolean add shapes: component2:solid1, component2:solid119
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid119"
'
''@ boolean add shapes: component2:solid1, component2:solid12
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid12"
'
''@ boolean add shapes: component2:solid1, component2:solid120
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid120"
'
''@ boolean add shapes: component2:solid1, component2:solid121
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid121"
'
''@ boolean add shapes: component2:solid1, component2:solid122
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid122"
'
''@ boolean add shapes: component2:solid1, component2:solid123
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid123"
'
''@ boolean add shapes: component2:solid1, component2:solid124
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid124"
'
''@ boolean add shapes: component2:solid1, component2:solid125
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid125"
'
''@ boolean add shapes: component2:solid1, component2:solid126
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid126"
'
''@ boolean add shapes: component2:solid1, component2:solid127
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid127"
'
''@ boolean add shapes: component2:solid1, component2:solid128
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid128"
'
''@ boolean add shapes: component2:solid1, component2:solid129
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid129"
'
''@ boolean add shapes: component2:solid1, component2:solid13
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid13"
'
''@ boolean add shapes: component2:solid1, component2:solid130
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid130"
'
''@ boolean add shapes: component2:solid1, component2:solid131
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid131"
'
''@ boolean add shapes: component2:solid1, component2:solid132
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid132"
'
''@ boolean add shapes: component2:solid1, component2:solid133
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid133"
'
''@ boolean add shapes: component2:solid1, component2:solid134
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid134"
'
''@ boolean add shapes: component2:solid1, component2:solid135
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid135"
'
''@ boolean add shapes: component2:solid1, component2:solid136
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid136"
'
''@ boolean add shapes: component2:solid1, component2:solid137
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid137"
'
''@ boolean add shapes: component2:solid1, component2:solid138
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid138"
'
''@ boolean add shapes: component2:solid1, component2:solid139
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid139"
'
''@ boolean add shapes: component2:solid1, component2:solid14
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid14"
'
''@ boolean add shapes: component2:solid1, component2:solid140
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid140"
'
''@ boolean add shapes: component2:solid1, component2:solid141
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid141"
'
''@ boolean add shapes: component2:solid1, component2:solid142
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid142"
'
''@ boolean add shapes: component2:solid1, component2:solid143
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid143"
'
''@ boolean add shapes: component2:solid1, component2:solid144
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid144"
'
''@ boolean add shapes: component2:solid1, component2:solid145
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid145"
'
''@ boolean add shapes: component2:solid1, component2:solid146
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid146"
'
''@ boolean add shapes: component2:solid1, component2:solid147
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid147"
'
''@ boolean add shapes: component2:solid1, component2:solid148
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid148"
'
''@ boolean add shapes: component2:solid1, component2:solid149
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid149"
'
''@ boolean add shapes: component2:solid1, component2:solid15
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid15"
'
''@ boolean add shapes: component2:solid1, component2:solid150
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid150"
'
''@ boolean add shapes: component2:solid1, component2:solid151
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid151"
'
''@ boolean add shapes: component2:solid1, component2:solid152
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid152"
'
''@ boolean add shapes: component2:solid1, component2:solid153
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid153"
'
''@ boolean add shapes: component2:solid1, component2:solid154
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid154"
'
''@ boolean add shapes: component2:solid1, component2:solid155
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid155"
'
''@ boolean add shapes: component2:solid1, component2:solid156
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid156"
'
''@ boolean add shapes: component2:solid1, component2:solid157
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid157"
'
''@ boolean add shapes: component2:solid1, component2:solid158
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid158"
'
''@ boolean add shapes: component2:solid1, component2:solid159
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid159"
'
''@ boolean add shapes: component2:solid1, component2:solid16
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid16"
'
''@ boolean add shapes: component2:solid1, component2:solid160
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid160"
'
''@ boolean add shapes: component2:solid1, component2:solid161
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid161"
'
''@ boolean add shapes: component2:solid1, component2:solid162
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid162"
'
''@ boolean add shapes: component2:solid1, component2:solid163
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid163"
'
''@ boolean add shapes: component2:solid1, component2:solid164
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid164"
'
''@ boolean add shapes: component2:solid1, component2:solid165
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid165"
'
''@ boolean add shapes: component2:solid1, component2:solid166
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid166"
'
''@ boolean add shapes: component2:solid1, component2:solid167
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid167"
'
''@ boolean add shapes: component2:solid1, component2:solid168
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid168"
'
''@ boolean add shapes: component2:solid1, component2:solid169
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid169"
'
''@ boolean add shapes: component2:solid1, component2:solid17
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid17"
'
''@ boolean add shapes: component2:solid1, component2:solid170
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid170"
'
''@ boolean add shapes: component2:solid1, component2:solid171
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid171"
'
''@ boolean add shapes: component2:solid1, component2:solid172
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid172"
'
''@ boolean add shapes: component2:solid1, component2:solid173
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid173"
'
''@ boolean add shapes: component2:solid1, component2:solid174
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid174"
'
''@ boolean add shapes: component2:solid1, component2:solid175
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid175"
'
''@ boolean add shapes: component2:solid1, component2:solid176
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid176"
'
''@ boolean add shapes: component2:solid1, component2:solid177
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid177"
'
''@ boolean add shapes: component2:solid1, component2:solid178
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid178"
'
''@ boolean add shapes: component2:solid1, component2:solid179
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid179"
'
''@ boolean add shapes: component2:solid1, component2:solid18
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid18"
'
''@ boolean add shapes: component2:solid1, component2:solid180
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid180"
'
''@ boolean add shapes: component2:solid1, component2:solid181
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid181"
'
''@ boolean add shapes: component2:solid1, component2:solid182
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid182"
'
''@ boolean add shapes: component2:solid1, component2:solid183
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid183"
'
''@ boolean add shapes: component2:solid1, component2:solid184
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid184"
'
''@ boolean add shapes: component2:solid1, component2:solid185
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid185"
'
''@ boolean add shapes: component2:solid1, component2:solid186
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid186"
'
''@ boolean add shapes: component2:solid1, component2:solid187
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid187"
'
''@ boolean add shapes: component2:solid1, component2:solid188
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid188"
'
''@ boolean add shapes: component2:solid1, component2:solid189
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid189"
'
''@ boolean add shapes: component2:solid1, component2:solid19
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid19"
'
''@ boolean add shapes: component2:solid1, component2:solid190
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid190"
'
''@ boolean add shapes: component2:solid1, component2:solid191
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid191"
'
''@ boolean add shapes: component2:solid1, component2:solid192
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid192"
'
''@ boolean add shapes: component2:solid1, component2:solid193
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid193"
'
''@ boolean add shapes: component2:solid1, component2:solid194
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid194"
'
''@ boolean add shapes: component2:solid1, component2:solid195
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid195"
'
''@ boolean add shapes: component2:solid1, component2:solid196
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid196"
'
''@ boolean add shapes: component2:solid1, component2:solid197
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid197"
'
''@ boolean add shapes: component2:solid1, component2:solid198
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid198"
'
''@ boolean add shapes: component2:solid1, component2:solid199
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid199"
'
''@ boolean add shapes: component2:solid1, component2:solid2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid2"
'
''@ boolean add shapes: component2:solid1, component2:solid20
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid20"
'
''@ boolean add shapes: component2:solid1, component2:solid200
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid200"
'
''@ boolean add shapes: component2:solid1, component2:solid201
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid201"
'
''@ boolean add shapes: component2:solid1, component2:solid202
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid202"
'
''@ boolean add shapes: component2:solid1, component2:solid203
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid203"
'
''@ boolean add shapes: component2:solid1, component2:solid204
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid204"
'
''@ boolean add shapes: component2:solid1, component2:solid205
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid205"
'
''@ boolean add shapes: component2:solid1, component2:solid206
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid206"
'
''@ boolean add shapes: component2:solid1, component2:solid207
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid207"
'
''@ boolean add shapes: component2:solid1, component2:solid208
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid208"
'
''@ boolean add shapes: component2:solid1, component2:solid209
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid209"
'
''@ boolean add shapes: component2:solid1, component2:solid21
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid21"
'
''@ boolean add shapes: component2:solid1, component2:solid210
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid210"
'
''@ boolean add shapes: component2:solid1, component2:solid211
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid211"
'
''@ boolean add shapes: component2:solid1, component2:solid212
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid212"
'
''@ boolean add shapes: component2:solid1, component2:solid213
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid213"
'
''@ boolean add shapes: component2:solid1, component2:solid214
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid214"
'
''@ boolean add shapes: component2:solid1, component2:solid215
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid215"
'
''@ boolean add shapes: component2:solid1, component2:solid216
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid216"
'
''@ boolean add shapes: component2:solid1, component2:solid217
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid217"
'
''@ boolean add shapes: component2:solid1, component2:solid218
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid218"
'
''@ boolean add shapes: component2:solid1, component2:solid219
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid219"
'
''@ boolean add shapes: component2:solid1, component2:solid22
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid22"
'
''@ boolean add shapes: component2:solid1, component2:solid220
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid220"
'
''@ boolean add shapes: component2:solid1, component2:solid221
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid221"
'
''@ boolean add shapes: component2:solid1, component2:solid222
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid222"
'
''@ boolean add shapes: component2:solid1, component2:solid223
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid223"
'
''@ boolean add shapes: component2:solid1, component2:solid224
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid224"
'
''@ boolean add shapes: component2:solid1, component2:solid225
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid225"
'
''@ boolean add shapes: component2:solid1, component2:solid226
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid226"
'
''@ boolean add shapes: component2:solid1, component2:solid227
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid227"
'
''@ boolean add shapes: component2:solid1, component2:solid228
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid228"
'
''@ boolean add shapes: component2:solid1, component2:solid229
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid229"
'
''@ boolean add shapes: component2:solid1, component2:solid23
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid23"
'
''@ boolean add shapes: component2:solid1, component2:solid230
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid230"
'
''@ boolean add shapes: component2:solid1, component2:solid231
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid231"
'
''@ boolean add shapes: component2:solid1, component2:solid232
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid232"
'
''@ boolean add shapes: component2:solid1, component2:solid233
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid233"
'
''@ boolean add shapes: component2:solid1, component2:solid234
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid234"
'
''@ boolean add shapes: component2:solid1, component2:solid235
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid235"
'
''@ boolean add shapes: component2:solid1, component2:solid236
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid236"
'
''@ boolean add shapes: component2:solid1, component2:solid237
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid237"
'
''@ boolean add shapes: component2:solid1, component2:solid238
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid238"
'
''@ boolean add shapes: component2:solid1, component2:solid239
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid239"
'
''@ boolean add shapes: component2:solid1, component2:solid24
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid24"
'
''@ boolean add shapes: component2:solid1, component2:solid240
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid240"
'
''@ boolean add shapes: component2:solid1, component2:solid241
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid241"
'
''@ boolean add shapes: component2:solid1, component2:solid242
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid242"
'
''@ boolean add shapes: component2:solid1, component2:solid243
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid243"
'
''@ boolean add shapes: component2:solid1, component2:solid244
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid244"
'
''@ boolean add shapes: component2:solid1, component2:solid245
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid245"
'
''@ boolean add shapes: component2:solid1, component2:solid246
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid246"
'
''@ boolean add shapes: component2:solid1, component2:solid247
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid247"
'
''@ boolean add shapes: component2:solid1, component2:solid248
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid248"
'
''@ boolean add shapes: component2:solid1, component2:solid249
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid249"
'
''@ boolean add shapes: component2:solid1, component2:solid25
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid25"
'
''@ boolean add shapes: component2:solid1, component2:solid250
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid250"
'
''@ boolean add shapes: component2:solid1, component2:solid251
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid251"
'
''@ boolean add shapes: component2:solid1, component2:solid252
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid252"
'
''@ boolean add shapes: component2:solid1, component2:solid253
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid253"
'
''@ boolean add shapes: component2:solid1, component2:solid254
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid254"
'
''@ boolean add shapes: component2:solid1, component2:solid255
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid255"
'
''@ boolean add shapes: component2:solid1, component2:solid256
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid256"
'
''@ boolean add shapes: component2:solid1, component2:solid257
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid257"
'
''@ boolean add shapes: component2:solid1, component2:solid258
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid258"
'
''@ boolean add shapes: component2:solid1, component2:solid259
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid259"
'
''@ boolean add shapes: component2:solid1, component2:solid26
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid26"
'
''@ boolean add shapes: component2:solid1, component2:solid260
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid260"
'
''@ boolean add shapes: component2:solid1, component2:solid261
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid261"
'
''@ boolean add shapes: component2:solid1, component2:solid262
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid262"
'
''@ boolean add shapes: component2:solid1, component2:solid263
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid263"
'
''@ boolean add shapes: component2:solid1, component2:solid264
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid264"
'
''@ boolean add shapes: component2:solid1, component2:solid265
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid265"
'
''@ boolean add shapes: component2:solid1, component2:solid266
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid266"
'
''@ boolean add shapes: component2:solid1, component2:solid267
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid267"
'
''@ boolean add shapes: component2:solid1, component2:solid268
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid268"
'
''@ boolean add shapes: component2:solid1, component2:solid269
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid269"
'
''@ boolean add shapes: component2:solid1, component2:solid27
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid27"
'
''@ boolean add shapes: component2:solid1, component2:solid270
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid270"
'
''@ boolean add shapes: component2:solid1, component2:solid271
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid271"
'
''@ boolean add shapes: component2:solid1, component2:solid272
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid272"
'
''@ boolean add shapes: component2:solid1, component2:solid273
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid273"
'
''@ boolean add shapes: component2:solid1, component2:solid274
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid274"
'
''@ boolean add shapes: component2:solid1, component2:solid275
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid275"
'
''@ boolean add shapes: component2:solid1, component2:solid276
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid276"
'
''@ boolean add shapes: component2:solid1, component2:solid277
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid277"
'
''@ boolean add shapes: component2:solid1, component2:solid278
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid278"
'
''@ boolean add shapes: component2:solid1, component2:solid279
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid279"
'
''@ boolean add shapes: component2:solid1, component2:solid28
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid28"
'
''@ boolean add shapes: component2:solid1, component2:solid280
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid280"
'
''@ boolean add shapes: component2:solid1, component2:solid281
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid281"
'
''@ boolean add shapes: component2:solid1, component2:solid282
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid282"
'
''@ boolean add shapes: component2:solid1, component2:solid283
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid283"
'
''@ boolean add shapes: component2:solid1, component2:solid284
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid284"
'
''@ boolean add shapes: component2:solid1, component2:solid285
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid285"
'
''@ boolean add shapes: component2:solid1, component2:solid286
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid286"
'
''@ boolean add shapes: component2:solid1, component2:solid287
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid287"
'
''@ boolean add shapes: component2:solid1, component2:solid288
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid288"
'
''@ boolean add shapes: component2:solid1, component2:solid289
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid289"
'
''@ boolean add shapes: component2:solid1, component2:solid29
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid29"
'
''@ boolean add shapes: component2:solid1, component2:solid290
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid290"
'
''@ boolean add shapes: component2:solid1, component2:solid291
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid291"
'
''@ boolean add shapes: component2:solid1, component2:solid292
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid292"
'
''@ boolean add shapes: component2:solid1, component2:solid293
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid293"
'
''@ boolean add shapes: component2:solid1, component2:solid294
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid294"
'
''@ boolean add shapes: component2:solid1, component2:solid295
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid295"
'
''@ boolean add shapes: component2:solid1, component2:solid296
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid296"
'
''@ boolean add shapes: component2:solid1, component2:solid297
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid297"
'
''@ boolean add shapes: component2:solid1, component2:solid298
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid298"
'
''@ boolean add shapes: component2:solid1, component2:solid299
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid299"
'
''@ boolean add shapes: component2:solid1, component2:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid3"
'
''@ boolean add shapes: component2:solid1, component2:solid30
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid30"
'
''@ boolean add shapes: component2:solid1, component2:solid300
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid300"
'
''@ boolean add shapes: component2:solid1, component2:solid301
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid301"
'
''@ boolean add shapes: component2:solid1, component2:solid302
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid302"
'
''@ boolean add shapes: component2:solid1, component2:solid31
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid31"
'
''@ boolean add shapes: component2:solid1, component2:solid32
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid32"
'
''@ boolean add shapes: component2:solid1, component2:solid33
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid33"
'
''@ boolean add shapes: component2:solid1, component2:solid34
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid34"
'
''@ boolean add shapes: component2:solid1, component2:solid35
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid35"
'
''@ boolean add shapes: component2:solid1, component2:solid36
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid36"
'
''@ boolean add shapes: component2:solid1, component2:solid37
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid37"
'
''@ boolean add shapes: component2:solid1, component2:solid38
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid38"
'
''@ boolean add shapes: component2:solid1, component2:solid39
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid39"
'
''@ boolean add shapes: component2:solid1, component2:solid4
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid4"
'
''@ boolean add shapes: component2:solid1, component2:solid40
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid40"
'
''@ boolean add shapes: component2:solid1, component2:solid41
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid41"
'
''@ boolean add shapes: component2:solid1, component2:solid42
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid42"
'
''@ boolean add shapes: component2:solid1, component2:solid43
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid43"
'
''@ boolean add shapes: component2:solid1, component2:solid44
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid44"
'
''@ boolean add shapes: component2:solid1, component2:solid45
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid45"
'
''@ boolean add shapes: component2:solid1, component2:solid46
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid46"
'
''@ boolean add shapes: component2:solid1, component2:solid47
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid47"
'
''@ boolean add shapes: component2:solid1, component2:solid48
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid48"
'
''@ boolean add shapes: component2:solid1, component2:solid49
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid49"
'
''@ boolean add shapes: component2:solid1, component2:solid5
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid5"
'
''@ boolean add shapes: component2:solid1, component2:solid50
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid50"
'
''@ boolean add shapes: component2:solid1, component2:solid51
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid51"
'
''@ boolean add shapes: component2:solid1, component2:solid52
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid52"
'
''@ boolean add shapes: component2:solid1, component2:solid53
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid53"
'
''@ boolean add shapes: component2:solid1, component2:solid54
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid54"
'
''@ boolean add shapes: component2:solid1, component2:solid55
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid55"
'
''@ boolean add shapes: component2:solid1, component2:solid56
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid56"
'
''@ boolean add shapes: component2:solid1, component2:solid57
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid57"
'
''@ boolean add shapes: component2:solid1, component2:solid58
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid58"
'
''@ boolean add shapes: component2:solid1, component2:solid59
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid59"
'
''@ boolean add shapes: component2:solid1, component2:solid6
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid6"
'
''@ boolean add shapes: component2:solid1, component2:solid60
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid60"
'
''@ boolean add shapes: component2:solid1, component2:solid61
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid61"
'
''@ boolean add shapes: component2:solid1, component2:solid62
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid62"
'
''@ boolean add shapes: component2:solid1, component2:solid63
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid63"
'
''@ boolean add shapes: component2:solid1, component2:solid64
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid64"
'
''@ boolean add shapes: component2:solid1, component2:solid65
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid65"
'
''@ boolean add shapes: component2:solid1, component2:solid66
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid66"
'
''@ boolean add shapes: component2:solid1, component2:solid67
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid67"
'
''@ boolean add shapes: component2:solid1, component2:solid68
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid68"
'
''@ boolean add shapes: component2:solid1, component2:solid69
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid69"
'
''@ boolean add shapes: component2:solid1, component2:solid7
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid7"
'
''@ boolean add shapes: component2:solid1, component2:solid70
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid70"
'
''@ boolean add shapes: component2:solid1, component2:solid71
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid71"
'
''@ boolean add shapes: component2:solid1, component2:solid72
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid72"
'
''@ boolean add shapes: component2:solid1, component2:solid73
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid73"
'
''@ boolean add shapes: component2:solid1, component2:solid74
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid74"
'
''@ boolean add shapes: component2:solid1, component2:solid75
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid75"
'
''@ boolean add shapes: component2:solid1, component2:solid76
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid76"
'
''@ boolean add shapes: component2:solid1, component2:solid77
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid77"
'
''@ boolean add shapes: component2:solid1, component2:solid78
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid78"
'
''@ boolean add shapes: component2:solid1, component2:solid79
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid79"
'
''@ boolean add shapes: component2:solid1, component2:solid8
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid8"
'
''@ boolean add shapes: component2:solid1, component2:solid80
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid80"
'
''@ boolean add shapes: component2:solid1, component2:solid81
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid81"
'
''@ boolean add shapes: component2:solid1, component2:solid82
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid82"
'
''@ boolean add shapes: component2:solid1, component2:solid83
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid83"
'
''@ boolean add shapes: component2:solid1, component2:solid84
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid84"
'
''@ boolean add shapes: component2:solid1, component2:solid85
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid85"
'
''@ boolean add shapes: component2:solid1, component2:solid86
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid86"
'
''@ boolean add shapes: component2:solid1, component2:solid87
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid87"
'
''@ boolean add shapes: component2:solid1, component2:solid88
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid88"
'
''@ boolean add shapes: component2:solid1, component2:solid89
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid89"
'
''@ boolean add shapes: component2:solid1, component2:solid9
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid9"
'
''@ boolean add shapes: component2:solid1, component2:solid90
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid90"
'
''@ boolean add shapes: component2:solid1, component2:solid91
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid91"
'
''@ boolean add shapes: component2:solid1, component2:solid92
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid92"
'
''@ boolean add shapes: component2:solid1, component2:solid93
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid93"
'
''@ boolean add shapes: component2:solid1, component2:solid94
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid94"
'
''@ boolean add shapes: component2:solid1, component2:solid95
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid95"
'
''@ boolean add shapes: component2:solid1, component2:solid96
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid96"
'
''@ boolean add shapes: component2:solid1, component2:solid97
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid97"
'
''@ boolean add shapes: component2:solid1, component2:solid98
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid98"
'
''@ boolean add shapes: component2:solid1, component2:solid99
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid99"
'
''@ create group: meshgroup8
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Group.Add "meshgroup8", "mesh"
'
''@ set local mesh properties for: meshgroup8
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With MeshSettings
'     With .ItemMeshSettings ("group$meshgroup8")
'          .SetMeshType "Tet"
'          .Set "LayerStackup", "Automatic"
'          .Set "MaterialIndependent", 0
'          .Set "OctreeSizeFaces", "0"
'          .Set "PatchIndependent", 0
'          .Set "Size", "100"
'     End With
'End With
'
''@ add items to group: "meshgroup8"
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Group.AddItem "solid$component2:solid1", "meshgroup8"
'
''@ set local mesh properties for: meshgroup8
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With MeshSettings
'     With .ItemMeshSettings ("group$meshgroup8")
'          .SetMeshType "Tet"
'          .Set "LayerStackup", "Automatic"
'          .Set "MaterialIndependent", 0
'          .Set "OctreeSizeFaces", "0"
'          .Set "PatchIndependent", 0
'          .Set "Size", "100"
'     End With
'End With
'
''@ delete component: component2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Component.Delete "component2"
'
''@ boolean add shapes: component2:solid1, component2:solid10
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid10"
'
''@ boolean add shapes: component2:solid1, component2:solid100
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid100"
'
''@ boolean add shapes: component2:solid1, component2:solid101
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid101"
'
''@ boolean add shapes: component2:solid1, component2:solid102
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid102"
'
''@ boolean add shapes: component2:solid1, component2:solid103
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid103"
'
''@ boolean add shapes: component2:solid1, component2:solid104
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid104"
'
''@ boolean add shapes: component2:solid1, component2:solid105
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid105"
'
''@ boolean add shapes: component2:solid1, component2:solid106
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid106"
'
''@ boolean add shapes: component2:solid1, component2:solid107
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid107"
'
''@ boolean add shapes: component2:solid1, component2:solid108
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid108"
'
''@ boolean add shapes: component2:solid1, component2:solid109
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid109"
'
''@ boolean add shapes: component2:solid1, component2:solid11
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid11"
'
''@ boolean add shapes: component2:solid1, component2:solid110
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid110"
'
''@ boolean add shapes: component2:solid1, component2:solid111
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid111"
'
''@ boolean add shapes: component2:solid1, component2:solid112
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid112"
'
''@ boolean add shapes: component2:solid1, component2:solid113
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid113"
'
''@ boolean add shapes: component2:solid1, component2:solid114
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid114"
'
''@ boolean add shapes: component2:solid1, component2:solid115
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid115"
'
''@ boolean add shapes: component2:solid1, component2:solid116
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid116"
'
''@ boolean add shapes: component2:solid1, component2:solid117
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid117"
'
''@ boolean add shapes: component2:solid1, component2:solid118
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid118"
'
''@ boolean add shapes: component2:solid1, component2:solid119
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid119"
'
''@ boolean add shapes: component2:solid1, component2:solid12
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid12"
'
''@ boolean add shapes: component2:solid1, component2:solid120
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid120"
'
''@ boolean add shapes: component2:solid1, component2:solid121
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid121"
'
''@ boolean add shapes: component2:solid1, component2:solid122
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid122"
'
''@ boolean add shapes: component2:solid1, component2:solid123
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid123"
'
''@ boolean add shapes: component2:solid1, component2:solid124
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid124"
'
''@ boolean add shapes: component2:solid1, component2:solid125
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid125"
'
''@ boolean add shapes: component2:solid1, component2:solid126
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid126"
'
''@ boolean add shapes: component2:solid1, component2:solid127
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid127"
'
''@ boolean add shapes: component2:solid1, component2:solid128
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid128"
'
''@ boolean add shapes: component2:solid1, component2:solid129
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid129"
'
''@ boolean add shapes: component2:solid1, component2:solid13
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid13"
'
''@ boolean add shapes: component2:solid1, component2:solid130
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid130"
'
''@ boolean add shapes: component2:solid1, component2:solid131
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid131"
'
''@ boolean add shapes: component2:solid1, component2:solid132
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid132"
'
''@ boolean add shapes: component2:solid1, component2:solid133
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid133"
'
''@ boolean add shapes: component2:solid1, component2:solid134
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid134"
'
''@ boolean add shapes: component2:solid1, component2:solid135
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid135"
'
''@ boolean add shapes: component2:solid1, component2:solid136
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid136"
'
''@ boolean add shapes: component2:solid1, component2:solid137
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid137"
'
''@ boolean add shapes: component2:solid1, component2:solid138
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid138"
'
''@ boolean add shapes: component2:solid1, component2:solid139
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid139"
'
''@ boolean add shapes: component2:solid1, component2:solid14
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid14"
'
''@ boolean add shapes: component2:solid1, component2:solid140
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid140"
'
''@ boolean add shapes: component2:solid1, component2:solid141
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid141"
'
''@ boolean add shapes: component2:solid1, component2:solid142
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid142"
'
''@ boolean add shapes: component2:solid1, component2:solid143
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid143"
'
''@ boolean add shapes: component2:solid1, component2:solid144
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid144"
'
''@ boolean add shapes: component2:solid1, component2:solid145
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid145"
'
''@ boolean add shapes: component2:solid1, component2:solid146
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid146"
'
''@ boolean add shapes: component2:solid1, component2:solid147
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid147"
'
''@ boolean add shapes: component2:solid1, component2:solid148
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid148"
'
''@ boolean add shapes: component2:solid1, component2:solid149
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid149"
'
''@ boolean add shapes: component2:solid1, component2:solid15
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid15"
'
''@ boolean add shapes: component2:solid1, component2:solid150
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid150"
'
''@ boolean add shapes: component2:solid1, component2:solid151
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid151"
'
''@ boolean add shapes: component2:solid1, component2:solid152
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid152"
'
''@ boolean add shapes: component2:solid1, component2:solid153
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid153"
'
''@ boolean add shapes: component2:solid1, component2:solid154
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid154"
'
''@ boolean add shapes: component2:solid1, component2:solid155
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid155"
'
''@ boolean add shapes: component2:solid1, component2:solid156
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid156"
'
''@ boolean add shapes: component2:solid1, component2:solid157
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid157"
'
''@ boolean add shapes: component2:solid1, component2:solid158
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid158"
'
''@ boolean add shapes: component2:solid1, component2:solid159
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid159"
'
''@ boolean add shapes: component2:solid1, component2:solid16
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid16"
'
''@ boolean add shapes: component2:solid1, component2:solid160
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid160"
'
''@ boolean add shapes: component2:solid1, component2:solid161
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid161"
'
''@ boolean add shapes: component2:solid1, component2:solid162
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid162"
'
''@ boolean add shapes: component2:solid1, component2:solid163
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid163"
'
''@ boolean add shapes: component2:solid1, component2:solid164
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid164"
'
''@ boolean add shapes: component2:solid1, component2:solid165
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid165"
'
''@ boolean add shapes: component2:solid1, component2:solid166
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid166"
'
''@ boolean add shapes: component2:solid1, component2:solid167
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid167"
'
''@ boolean add shapes: component2:solid1, component2:solid168
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid168"
'
''@ boolean add shapes: component2:solid1, component2:solid169
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid169"
'
''@ boolean add shapes: component2:solid1, component2:solid17
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid17"
'
''@ boolean add shapes: component2:solid1, component2:solid170
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid170"
'
''@ boolean add shapes: component2:solid1, component2:solid171
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid171"
'
''@ boolean add shapes: component2:solid1, component2:solid172
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid172"
'
''@ boolean add shapes: component2:solid1, component2:solid173
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid173"
'
''@ boolean add shapes: component2:solid1, component2:solid174
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid174"
'
''@ boolean add shapes: component2:solid1, component2:solid175
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid175"
'
''@ boolean add shapes: component2:solid1, component2:solid176
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid176"
'
''@ boolean add shapes: component2:solid1, component2:solid177
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid177"
'
''@ boolean add shapes: component2:solid1, component2:solid178
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid178"
'
''@ boolean add shapes: component2:solid1, component2:solid179
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid179"
'
''@ boolean add shapes: component2:solid1, component2:solid18
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid18"
'
''@ boolean add shapes: component2:solid1, component2:solid180
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid180"
'
''@ boolean add shapes: component2:solid1, component2:solid181
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid181"
'
''@ boolean add shapes: component2:solid1, component2:solid182
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid182"
'
''@ boolean add shapes: component2:solid1, component2:solid183
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid183"
'
''@ boolean add shapes: component2:solid1, component2:solid184
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid184"
'
''@ boolean add shapes: component2:solid1, component2:solid185
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid185"
'
''@ boolean add shapes: component2:solid1, component2:solid186
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid186"
'
''@ boolean add shapes: component2:solid1, component2:solid187
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid187"
'
''@ boolean add shapes: component2:solid1, component2:solid188
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid188"
'
''@ boolean add shapes: component2:solid1, component2:solid189
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid189"
'
''@ boolean add shapes: component2:solid1, component2:solid19
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid19"
'
''@ boolean add shapes: component2:solid1, component2:solid190
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid190"
'
''@ boolean add shapes: component2:solid1, component2:solid191
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid191"
'
''@ boolean add shapes: component2:solid1, component2:solid192
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid192"
'
''@ boolean add shapes: component2:solid1, component2:solid193
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid193"
'
''@ boolean add shapes: component2:solid1, component2:solid194
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid194"
'
''@ boolean add shapes: component2:solid1, component2:solid195
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid195"
'
''@ boolean add shapes: component2:solid1, component2:solid196
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid196"
'
''@ boolean add shapes: component2:solid1, component2:solid197
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid197"
'
''@ boolean add shapes: component2:solid1, component2:solid198
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid198"
'
''@ boolean add shapes: component2:solid1, component2:solid199
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid199"
'
''@ boolean add shapes: component2:solid1, component2:solid2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid2"
'
''@ boolean add shapes: component2:solid1, component2:solid20
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid20"
'
''@ boolean add shapes: component2:solid1, component2:solid200
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid200"
'
''@ boolean add shapes: component2:solid1, component2:solid201
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid201"
'
''@ boolean add shapes: component2:solid1, component2:solid202
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid202"
'
''@ boolean add shapes: component2:solid1, component2:solid203
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid203"
'
''@ boolean add shapes: component2:solid1, component2:solid204
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid204"
'
''@ boolean add shapes: component2:solid1, component2:solid205
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid205"
'
''@ boolean add shapes: component2:solid1, component2:solid206
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid206"
'
''@ boolean add shapes: component2:solid1, component2:solid207
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid207"
'
''@ boolean add shapes: component2:solid1, component2:solid208
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid208"
'
''@ boolean add shapes: component2:solid1, component2:solid209
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid209"
'
''@ boolean add shapes: component2:solid1, component2:solid21
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid21"
'
''@ boolean add shapes: component2:solid1, component2:solid210
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid210"
'
''@ boolean add shapes: component2:solid1, component2:solid211
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid211"
'
''@ boolean add shapes: component2:solid1, component2:solid212
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid212"
'
''@ boolean add shapes: component2:solid1, component2:solid213
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid213"
'
''@ boolean add shapes: component2:solid1, component2:solid214
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid214"
'
''@ boolean add shapes: component2:solid1, component2:solid215
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid215"
'
''@ boolean add shapes: component2:solid1, component2:solid216
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid216"
'
''@ boolean add shapes: component2:solid1, component2:solid217
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid217"
'
''@ boolean add shapes: component2:solid1, component2:solid218
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid218"
'
''@ boolean add shapes: component2:solid1, component2:solid219
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid219"
'
''@ boolean add shapes: component2:solid1, component2:solid22
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid22"
'
''@ boolean add shapes: component2:solid1, component2:solid220
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid220"
'
''@ boolean add shapes: component2:solid1, component2:solid221
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid221"
'
''@ boolean add shapes: component2:solid1, component2:solid222
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid222"
'
''@ boolean add shapes: component2:solid1, component2:solid223
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid223"
'
''@ boolean add shapes: component2:solid1, component2:solid224
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid224"
'
''@ boolean add shapes: component2:solid1, component2:solid225
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid225"
'
''@ boolean add shapes: component2:solid1, component2:solid226
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid226"
'
''@ boolean add shapes: component2:solid1, component2:solid227
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid227"
'
''@ boolean add shapes: component2:solid1, component2:solid228
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid228"
'
''@ boolean add shapes: component2:solid1, component2:solid229
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid229"
'
''@ boolean add shapes: component2:solid1, component2:solid23
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid23"
'
''@ boolean add shapes: component2:solid1, component2:solid230
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid230"
'
''@ boolean add shapes: component2:solid1, component2:solid231
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid231"
'
''@ boolean add shapes: component2:solid1, component2:solid232
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid232"
'
''@ boolean add shapes: component2:solid1, component2:solid233
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid233"
'
''@ boolean add shapes: component2:solid1, component2:solid234
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid234"
'
''@ boolean add shapes: component2:solid1, component2:solid235
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid235"
'
''@ boolean add shapes: component2:solid1, component2:solid236
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid236"
'
''@ boolean add shapes: component2:solid1, component2:solid237
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid237"
'
''@ boolean add shapes: component2:solid1, component2:solid238
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid238"
'
''@ boolean add shapes: component2:solid1, component2:solid239
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid239"
'
''@ boolean add shapes: component2:solid1, component2:solid24
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid24"
'
''@ boolean add shapes: component2:solid1, component2:solid240
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid240"
'
''@ boolean add shapes: component2:solid1, component2:solid241
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid241"
'
''@ boolean add shapes: component2:solid1, component2:solid242
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid242"
'
''@ boolean add shapes: component2:solid1, component2:solid243
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid243"
'
''@ boolean add shapes: component2:solid1, component2:solid244
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid244"
'
''@ boolean add shapes: component2:solid1, component2:solid245
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid245"
'
''@ boolean add shapes: component2:solid1, component2:solid246
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid246"
'
''@ boolean add shapes: component2:solid1, component2:solid247
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid247"
'
''@ boolean add shapes: component2:solid1, component2:solid248
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid248"
'
''@ boolean add shapes: component2:solid1, component2:solid249
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid249"
'
''@ boolean add shapes: component2:solid1, component2:solid25
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid25"
'
''@ boolean add shapes: component2:solid1, component2:solid250
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid250"
'
''@ boolean add shapes: component2:solid1, component2:solid251
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid251"
'
''@ boolean add shapes: component2:solid1, component2:solid252
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid252"
'
''@ boolean add shapes: component2:solid1, component2:solid253
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid253"
'
''@ boolean add shapes: component2:solid1, component2:solid254
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid254"
'
''@ boolean add shapes: component2:solid1, component2:solid255
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid255"
'
''@ boolean add shapes: component2:solid1, component2:solid256
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid256"
'
''@ boolean add shapes: component2:solid1, component2:solid257
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid257"
'
''@ boolean add shapes: component2:solid1, component2:solid258
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid258"
'
''@ boolean add shapes: component2:solid1, component2:solid259
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid259"
'
''@ boolean add shapes: component2:solid1, component2:solid26
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid26"
'
''@ boolean add shapes: component2:solid1, component2:solid260
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid260"
'
''@ boolean add shapes: component2:solid1, component2:solid261
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid261"
'
''@ boolean add shapes: component2:solid1, component2:solid262
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid262"
'
''@ boolean add shapes: component2:solid1, component2:solid263
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid263"
'
''@ boolean add shapes: component2:solid1, component2:solid264
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid264"
'
''@ boolean add shapes: component2:solid1, component2:solid265
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid265"
'
''@ boolean add shapes: component2:solid1, component2:solid266
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid266"
'
''@ boolean add shapes: component2:solid1, component2:solid267
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid267"
'
''@ boolean add shapes: component2:solid1, component2:solid268
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid268"
'
''@ boolean add shapes: component2:solid1, component2:solid269
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid269"
'
''@ boolean add shapes: component2:solid1, component2:solid27
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid27"
'
''@ boolean add shapes: component2:solid1, component2:solid270
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid270"
'
''@ boolean add shapes: component2:solid1, component2:solid271
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid271"
'
''@ boolean add shapes: component2:solid1, component2:solid272
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid272"
'
''@ boolean add shapes: component2:solid1, component2:solid273
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid273"
'
''@ boolean add shapes: component2:solid1, component2:solid274
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid274"
'
''@ boolean add shapes: component2:solid1, component2:solid275
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid275"
'
''@ boolean add shapes: component2:solid1, component2:solid276
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid276"
'
''@ boolean add shapes: component2:solid1, component2:solid277
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid277"
'
''@ boolean add shapes: component2:solid1, component2:solid278
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid278"
'
''@ boolean add shapes: component2:solid1, component2:solid279
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid279"
'
''@ boolean add shapes: component2:solid1, component2:solid28
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid28"
'
''@ boolean add shapes: component2:solid1, component2:solid280
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid280"
'
''@ boolean add shapes: component2:solid1, component2:solid281
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid281"
'
''@ boolean add shapes: component2:solid1, component2:solid282
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid282"
'
''@ boolean add shapes: component2:solid1, component2:solid283
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid283"
'
''@ boolean add shapes: component2:solid1, component2:solid284
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid284"
'
''@ boolean add shapes: component2:solid1, component2:solid285
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid285"
'
''@ boolean add shapes: component2:solid1, component2:solid286
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid286"
'
''@ boolean add shapes: component2:solid1, component2:solid287
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid287"
'
''@ boolean add shapes: component2:solid1, component2:solid288
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid288"
'
''@ boolean add shapes: component2:solid1, component2:solid289
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid289"
'
''@ boolean add shapes: component2:solid1, component2:solid29
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid29"
'
''@ boolean add shapes: component2:solid1, component2:solid290
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid290"
'
''@ boolean add shapes: component2:solid1, component2:solid291
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid291"
'
''@ boolean add shapes: component2:solid1, component2:solid292
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid292"
'
''@ boolean add shapes: component2:solid1, component2:solid293
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid293"
'
''@ boolean add shapes: component2:solid1, component2:solid294
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid294"
'
''@ boolean add shapes: component2:solid1, component2:solid295
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid295"
'
''@ boolean add shapes: component2:solid1, component2:solid296
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid296"
'
''@ boolean add shapes: component2:solid1, component2:solid297
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid297"
'
''@ boolean add shapes: component2:solid1, component2:solid298
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid298"
'
''@ boolean add shapes: component2:solid1, component2:solid299
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid299"
'
''@ boolean add shapes: component2:solid1, component2:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid3"
'
''@ boolean add shapes: component2:solid1, component2:solid30
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid30"
'
''@ boolean add shapes: component2:solid1, component2:solid300
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid300"
'
''@ boolean add shapes: component2:solid1, component2:solid301
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid301"
'
''@ boolean add shapes: component2:solid1, component2:solid302
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid302"
'
''@ boolean add shapes: component2:solid1, component2:solid303
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid303"
'
''@ boolean add shapes: component2:solid1, component2:solid304
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid304"
'
''@ boolean add shapes: component2:solid1, component2:solid305
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid305"
'
''@ boolean add shapes: component2:solid1, component2:solid306
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid306"
'
''@ boolean add shapes: component2:solid1, component2:solid307
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid307"
'
''@ boolean add shapes: component2:solid1, component2:solid308
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid308"
'
''@ boolean add shapes: component2:solid1, component2:solid309
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid309"
'
''@ boolean add shapes: component2:solid1, component2:solid31
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid31"
'
''@ boolean add shapes: component2:solid1, component2:solid310
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid310"
'
''@ boolean add shapes: component2:solid1, component2:solid311
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid311"
'
''@ boolean add shapes: component2:solid1, component2:solid312
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid312"
'
''@ boolean add shapes: component2:solid1, component2:solid313
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid313"
'
''@ boolean add shapes: component2:solid1, component2:solid314
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid314"
'
''@ boolean add shapes: component2:solid1, component2:solid315
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid315"
'
''@ boolean add shapes: component2:solid1, component2:solid316
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid316"
'
''@ boolean add shapes: component2:solid1, component2:solid317
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid317"
'
''@ boolean add shapes: component2:solid1, component2:solid318
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid318"
'
''@ boolean add shapes: component2:solid1, component2:solid319
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid319"
'
''@ boolean add shapes: component2:solid1, component2:solid32
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid32"
'
''@ boolean add shapes: component2:solid1, component2:solid320
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid320"
'
''@ boolean add shapes: component2:solid1, component2:solid321
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid321"
'
''@ boolean add shapes: component2:solid1, component2:solid322
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid322"
'
''@ boolean add shapes: component2:solid1, component2:solid323
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid323"
'
''@ boolean add shapes: component2:solid1, component2:solid324
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid324"
'
''@ boolean add shapes: component2:solid1, component2:solid325
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid325"
'
''@ boolean add shapes: component2:solid1, component2:solid326
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid326"
'
''@ boolean add shapes: component2:solid1, component2:solid327
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid327"
'
''@ boolean add shapes: component2:solid1, component2:solid328
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid328"
'
''@ boolean add shapes: component2:solid1, component2:solid329
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid329"
'
''@ boolean add shapes: component2:solid1, component2:solid33
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid33"
'
''@ boolean add shapes: component2:solid1, component2:solid330
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid330"
'
''@ boolean add shapes: component2:solid1, component2:solid331
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid331"
'
''@ boolean add shapes: component2:solid1, component2:solid332
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid332"
'
''@ boolean add shapes: component2:solid1, component2:solid333
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid333"
'
''@ boolean add shapes: component2:solid1, component2:solid334
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid334"
'
''@ boolean add shapes: component2:solid1, component2:solid335
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid335"
'
''@ boolean add shapes: component2:solid1, component2:solid336
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid336"
'
''@ boolean add shapes: component2:solid1, component2:solid337
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid337"
'
''@ boolean add shapes: component2:solid1, component2:solid338
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid338"
'
''@ boolean add shapes: component2:solid1, component2:solid339
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid339"
'
''@ boolean add shapes: component2:solid1, component2:solid34
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid34"
'
''@ boolean add shapes: component2:solid1, component2:solid340
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid340"
'
''@ boolean add shapes: component2:solid1, component2:solid341
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid341"
'
''@ boolean add shapes: component2:solid1, component2:solid342
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid342"
'
''@ boolean add shapes: component2:solid1, component2:solid343
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid343"
'
''@ boolean add shapes: component2:solid1, component2:solid344
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid344"
'
''@ boolean add shapes: component2:solid1, component2:solid345
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid345"
'
''@ boolean add shapes: component2:solid1, component2:solid346
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid346"
'
''@ boolean add shapes: component2:solid1, component2:solid347
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid347"
'
''@ boolean add shapes: component2:solid1, component2:solid348
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid348"
'
''@ boolean add shapes: component2:solid1, component2:solid349
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid349"
'
''@ boolean add shapes: component2:solid1, component2:solid35
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid35"
'
''@ boolean add shapes: component2:solid1, component2:solid350
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid350"
'
''@ boolean add shapes: component2:solid1, component2:solid351
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid351"
'
''@ boolean add shapes: component2:solid1, component2:solid352
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid352"
'
''@ boolean add shapes: component2:solid1, component2:solid353
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid353"
'
''@ boolean add shapes: component2:solid1, component2:solid354
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid354"
'
''@ boolean add shapes: component2:solid1, component2:solid355
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid355"
'
''@ boolean add shapes: component2:solid1, component2:solid356
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid356"
'
''@ boolean add shapes: component2:solid1, component2:solid357
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid357"
'
''@ boolean add shapes: component2:solid1, component2:solid358
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid358"
'
''@ boolean add shapes: component2:solid1, component2:solid359
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid359"
'
''@ boolean add shapes: component2:solid1, component2:solid36
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid36"
'
''@ boolean add shapes: component2:solid1, component2:solid360
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid360"
'
''@ boolean add shapes: component2:solid1, component2:solid361
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid361"
'
''@ boolean add shapes: component2:solid1, component2:solid362
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid362"
'
''@ boolean add shapes: component2:solid1, component2:solid363
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid363"
'
''@ boolean add shapes: component2:solid1, component2:solid364
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid364"
'
''@ boolean add shapes: component2:solid1, component2:solid365
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid365"
'
''@ boolean add shapes: component2:solid1, component2:solid366
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid366"
'
''@ boolean add shapes: component2:solid1, component2:solid367
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid367"
'
''@ boolean add shapes: component2:solid1, component2:solid368
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid368"
'
''@ boolean add shapes: component2:solid1, component2:solid369
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid369"
'
''@ boolean add shapes: component2:solid1, component2:solid37
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid37"
'
''@ boolean add shapes: component2:solid1, component2:solid370
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid370"
'
''@ boolean add shapes: component2:solid1, component2:solid371
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid371"
'
''@ boolean add shapes: component2:solid1, component2:solid372
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid372"
'
''@ boolean add shapes: component2:solid1, component2:solid373
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid373"
'
''@ boolean add shapes: component2:solid1, component2:solid374
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid374"
'
''@ boolean add shapes: component2:solid1, component2:solid375
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid375"
'
''@ boolean add shapes: component2:solid1, component2:solid376
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid376"
'
''@ boolean add shapes: component2:solid1, component2:solid377
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid377"
'
''@ boolean add shapes: component2:solid1, component2:solid378
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid378"
'
''@ boolean add shapes: component2:solid1, component2:solid379
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid379"
'
''@ boolean add shapes: component2:solid1, component2:solid38
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid38"
'
''@ boolean add shapes: component2:solid1, component2:solid380
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid380"
'
''@ boolean add shapes: component2:solid1, component2:solid381
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid381"
'
''@ boolean add shapes: component2:solid1, component2:solid382
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid382"
'
''@ boolean add shapes: component2:solid1, component2:solid383
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid383"
'
''@ boolean add shapes: component2:solid1, component2:solid384
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid384"
'
''@ boolean add shapes: component2:solid1, component2:solid385
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid385"
'
''@ boolean add shapes: component2:solid1, component2:solid386
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid386"
'
''@ boolean add shapes: component2:solid1, component2:solid387
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid387"
'
''@ boolean add shapes: component2:solid1, component2:solid388
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid388"
'
''@ boolean add shapes: component2:solid1, component2:solid389
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid389"
'
''@ boolean add shapes: component2:solid1, component2:solid39
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid39"
'
''@ boolean add shapes: component2:solid1, component2:solid390
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid390"
'
''@ boolean add shapes: component2:solid1, component2:solid391
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid391"
'
''@ boolean add shapes: component2:solid1, component2:solid392
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid392"
'
''@ boolean add shapes: component2:solid1, component2:solid393
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid393"
'
''@ boolean add shapes: component2:solid1, component2:solid394
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid394"
'
''@ boolean add shapes: component2:solid1, component2:solid395
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid395"
'
''@ boolean add shapes: component2:solid1, component2:solid396
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid396"
'
''@ boolean add shapes: component2:solid1, component2:solid397
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid397"
'
''@ boolean add shapes: component2:solid1, component2:solid398
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid398"
'
''@ boolean add shapes: component2:solid1, component2:solid399
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid399"
'
''@ boolean add shapes: component2:solid1, component2:solid4
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid4"
'
''@ boolean add shapes: component2:solid1, component2:solid40
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid40"
'
''@ boolean add shapes: component2:solid1, component2:solid400
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid400"
'
''@ boolean add shapes: component2:solid1, component2:solid401
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid401"
'
''@ boolean add shapes: component2:solid1, component2:solid402
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid402"
'
''@ boolean add shapes: component2:solid1, component2:solid403
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid403"
'
''@ boolean add shapes: component2:solid1, component2:solid404
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid404"
'
''@ boolean add shapes: component2:solid1, component2:solid405
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid405"
'
''@ boolean add shapes: component2:solid1, component2:solid406
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid406"
'
''@ boolean add shapes: component2:solid1, component2:solid407
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid407"
'
''@ boolean add shapes: component2:solid1, component2:solid408
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid408"
'
''@ boolean add shapes: component2:solid1, component2:solid409
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid409"
'
''@ boolean add shapes: component2:solid1, component2:solid41
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid41"
'
''@ boolean add shapes: component2:solid1, component2:solid410
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid410"
'
''@ boolean add shapes: component2:solid1, component2:solid411
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid411"
'
''@ boolean add shapes: component2:solid1, component2:solid412
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid412"
'
''@ boolean add shapes: component2:solid1, component2:solid413
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid413"
'
''@ boolean add shapes: component2:solid1, component2:solid414
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid414"
'
''@ boolean add shapes: component2:solid1, component2:solid415
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid415"
'
''@ boolean add shapes: component2:solid1, component2:solid416
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid416"
'
''@ boolean add shapes: component2:solid1, component2:solid417
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid417"
'
''@ boolean add shapes: component2:solid1, component2:solid418
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid418"
'
''@ boolean add shapes: component2:solid1, component2:solid419
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid419"
'
''@ boolean add shapes: component2:solid1, component2:solid42
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid42"
'
''@ boolean add shapes: component2:solid1, component2:solid420
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid420"
'
''@ boolean add shapes: component2:solid1, component2:solid421
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid421"
'
''@ boolean add shapes: component2:solid1, component2:solid422
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid422"
'
''@ boolean add shapes: component2:solid1, component2:solid423
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid423"
'
''@ boolean add shapes: component2:solid1, component2:solid424
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid424"
'
''@ boolean add shapes: component2:solid1, component2:solid425
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid425"
'
''@ boolean add shapes: component2:solid1, component2:solid426
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid426"
'
''@ boolean add shapes: component2:solid1, component2:solid427
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid427"
'
''@ boolean add shapes: component2:solid1, component2:solid428
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid428"
'
''@ boolean add shapes: component2:solid1, component2:solid429
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid429"
'
''@ boolean add shapes: component2:solid1, component2:solid43
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid43"
'
''@ boolean add shapes: component2:solid1, component2:solid430
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid430"
'
''@ boolean add shapes: component2:solid1, component2:solid431
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid431"
'
''@ boolean add shapes: component2:solid1, component2:solid432
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid432"
'
''@ boolean add shapes: component2:solid1, component2:solid433
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid433"
'
''@ boolean add shapes: component2:solid1, component2:solid434
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid434"
'
''@ boolean add shapes: component2:solid1, component2:solid435
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid435"
'
''@ boolean add shapes: component2:solid1, component2:solid436
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid436"
'
''@ boolean add shapes: component2:solid1, component2:solid437
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid437"
'
''@ boolean add shapes: component2:solid1, component2:solid438
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid438"
'
''@ boolean add shapes: component2:solid1, component2:solid439
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid439"
'
''@ boolean add shapes: component2:solid1, component2:solid44
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid44"
'
''@ boolean add shapes: component2:solid1, component2:solid440
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid440"
'
''@ boolean add shapes: component2:solid1, component2:solid441
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid441"
'
''@ boolean add shapes: component2:solid1, component2:solid442
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid442"
'
''@ boolean add shapes: component2:solid1, component2:solid443
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid443"
'
''@ boolean add shapes: component2:solid1, component2:solid444
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid444"
'
''@ boolean add shapes: component2:solid1, component2:solid445
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid445"
'
''@ boolean add shapes: component2:solid1, component2:solid446
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid446"
'
''@ boolean add shapes: component2:solid1, component2:solid447
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid447"
'
''@ boolean add shapes: component2:solid1, component2:solid448
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid448"
'
''@ boolean add shapes: component2:solid1, component2:solid449
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid449"
'
''@ boolean add shapes: component2:solid1, component2:solid45
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid45"
'
''@ boolean add shapes: component2:solid1, component2:solid450
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid450"
'
''@ boolean add shapes: component2:solid1, component2:solid451
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid451"
'
''@ boolean add shapes: component2:solid1, component2:solid452
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid452"
'
''@ boolean add shapes: component2:solid1, component2:solid453
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid453"
'
''@ boolean add shapes: component2:solid1, component2:solid454
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid454"
'
''@ boolean add shapes: component2:solid1, component2:solid455
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid455"
'
''@ boolean add shapes: component2:solid1, component2:solid456
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid456"
'
''@ boolean add shapes: component2:solid1, component2:solid457
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid457"
'
''@ boolean add shapes: component2:solid1, component2:solid458
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid458"
'
''@ boolean add shapes: component2:solid1, component2:solid459
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid459"
'
''@ boolean add shapes: component2:solid1, component2:solid46
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid46"
'
''@ boolean add shapes: component2:solid1, component2:solid460
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid460"
'
''@ boolean add shapes: component2:solid1, component2:solid461
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid461"
'
''@ boolean add shapes: component2:solid1, component2:solid462
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid462"
'
''@ boolean add shapes: component2:solid1, component2:solid463
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid463"
'
''@ boolean add shapes: component2:solid1, component2:solid464
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid464"
'
''@ boolean add shapes: component2:solid1, component2:solid465
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid465"
'
''@ boolean add shapes: component2:solid1, component2:solid466
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid466"
'
''@ boolean add shapes: component2:solid1, component2:solid467
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid467"
'
''@ boolean add shapes: component2:solid1, component2:solid468
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid468"
'
''@ boolean add shapes: component2:solid1, component2:solid469
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid469"
'
''@ boolean add shapes: component2:solid1, component2:solid47
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid47"
'
''@ boolean add shapes: component2:solid1, component2:solid470
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid470"
'
''@ boolean add shapes: component2:solid1, component2:solid471
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid471"
'
''@ boolean add shapes: component2:solid1, component2:solid472
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid472"
'
''@ boolean add shapes: component2:solid1, component2:solid473
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid473"
'
''@ boolean add shapes: component2:solid1, component2:solid474
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid474"
'
''@ boolean add shapes: component2:solid1, component2:solid475
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid475"
'
''@ boolean add shapes: component2:solid1, component2:solid476
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid476"
'
''@ boolean add shapes: component2:solid1, component2:solid477
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid477"
'
''@ boolean add shapes: component2:solid1, component2:solid478
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid478"
'
''@ boolean add shapes: component2:solid1, component2:solid479
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid479"
'
''@ boolean add shapes: component2:solid1, component2:solid48
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid48"
'
''@ boolean add shapes: component2:solid1, component2:solid480
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid480"
'
''@ boolean add shapes: component2:solid1, component2:solid481
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid481"
'
''@ boolean add shapes: component2:solid1, component2:solid482
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid482"
'
''@ boolean add shapes: component2:solid1, component2:solid483
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid483"
'
''@ boolean add shapes: component2:solid1, component2:solid484
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid484"
'
''@ boolean add shapes: component2:solid1, component2:solid485
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid485"
'
''@ boolean add shapes: component2:solid1, component2:solid486
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid486"
'
''@ boolean add shapes: component2:solid1, component2:solid487
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid487"
'
''@ boolean add shapes: component2:solid1, component2:solid488
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid488"
'
''@ boolean add shapes: component2:solid1, component2:solid489
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid489"
'
''@ boolean add shapes: component2:solid1, component2:solid49
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid49"
'
''@ boolean add shapes: component2:solid1, component2:solid490
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid490"
'
''@ boolean add shapes: component2:solid1, component2:solid491
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid491"
'
''@ boolean add shapes: component2:solid1, component2:solid492
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid492"
'
''@ boolean add shapes: component2:solid1, component2:solid493
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid493"
'
''@ boolean add shapes: component2:solid1, component2:solid494
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid494"
'
''@ boolean add shapes: component2:solid1, component2:solid495
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid495"
'
''@ boolean add shapes: component2:solid1, component2:solid496
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid496"
'
''@ boolean add shapes: component2:solid1, component2:solid497
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid497"
'
''@ boolean add shapes: component2:solid1, component2:solid498
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid498"
'
''@ boolean add shapes: component2:solid1, component2:solid499
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid499"
'
''@ boolean add shapes: component2:solid1, component2:solid5
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid5"
'
''@ boolean add shapes: component2:solid1, component2:solid50
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid50"
'
''@ boolean add shapes: component2:solid1, component2:solid51
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid51"
'
''@ boolean add shapes: component2:solid1, component2:solid52
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid52"
'
''@ boolean add shapes: component2:solid1, component2:solid53
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid53"
'
''@ boolean add shapes: component2:solid1, component2:solid54
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid54"
'
''@ boolean add shapes: component2:solid1, component2:solid55
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid55"
'
''@ boolean add shapes: component2:solid1, component2:solid56
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid56"
'
''@ boolean add shapes: component2:solid1, component2:solid57
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid57"
'
''@ boolean add shapes: component2:solid1, component2:solid58
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid58"
'
''@ boolean add shapes: component2:solid1, component2:solid59
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid59"
'
''@ boolean add shapes: component2:solid1, component2:solid6
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid6"
'
''@ boolean add shapes: component2:solid1, component2:solid60
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid60"
'
''@ boolean add shapes: component2:solid1, component2:solid61
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid61"
'
''@ boolean add shapes: component2:solid1, component2:solid62
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid62"
'
''@ boolean add shapes: component2:solid1, component2:solid63
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid63"
'
''@ boolean add shapes: component2:solid1, component2:solid64
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid64"
'
''@ boolean add shapes: component2:solid1, component2:solid65
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid65"
'
''@ boolean add shapes: component2:solid1, component2:solid66
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid66"
'
''@ boolean add shapes: component2:solid1, component2:solid67
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid67"
'
''@ boolean add shapes: component2:solid1, component2:solid68
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid68"
'
''@ boolean add shapes: component2:solid1, component2:solid69
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid69"
'
''@ boolean add shapes: component2:solid1, component2:solid7
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid7"
'
''@ boolean add shapes: component2:solid1, component2:solid70
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid70"
'
''@ boolean add shapes: component2:solid1, component2:solid71
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid71"
'
''@ boolean add shapes: component2:solid1, component2:solid72
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid72"
'
''@ boolean add shapes: component2:solid1, component2:solid73
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid73"
'
''@ boolean add shapes: component2:solid1, component2:solid74
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid74"
'
''@ boolean add shapes: component2:solid1, component2:solid75
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid75"
'
''@ boolean add shapes: component2:solid1, component2:solid76
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid76"
'
''@ boolean add shapes: component2:solid1, component2:solid77
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid77"
'
''@ boolean add shapes: component2:solid1, component2:solid78
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid78"
'
''@ boolean add shapes: component2:solid1, component2:solid79
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid79"
'
''@ boolean add shapes: component2:solid1, component2:solid8
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid8"
'
''@ boolean add shapes: component2:solid1, component2:solid80
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid80"
'
''@ boolean add shapes: component2:solid1, component2:solid81
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid81"
'
''@ boolean add shapes: component2:solid1, component2:solid82
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid82"
'
''@ boolean add shapes: component2:solid1, component2:solid83
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid83"
'
''@ boolean add shapes: component2:solid1, component2:solid84
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid84"
'
''@ boolean add shapes: component2:solid1, component2:solid85
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid85"
'
''@ boolean add shapes: component2:solid1, component2:solid86
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid86"
'
''@ boolean add shapes: component2:solid1, component2:solid87
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid87"
'
''@ boolean add shapes: component2:solid1, component2:solid88
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid88"
'
''@ boolean add shapes: component2:solid1, component2:solid89
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid89"
'
''@ boolean add shapes: component2:solid1, component2:solid9
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid9"
'
''@ boolean add shapes: component2:solid1, component2:solid90
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid90"
'
''@ boolean add shapes: component2:solid1, component2:solid91
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid91"
'
''@ boolean add shapes: component2:solid1, component2:solid92
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid92"
'
''@ boolean add shapes: component2:solid1, component2:solid93
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid93"
'
''@ boolean add shapes: component2:solid1, component2:solid94
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid94"
'
''@ boolean add shapes: component2:solid1, component2:solid95
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid95"
'
''@ boolean add shapes: component2:solid1, component2:solid96
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid96"
'
''@ boolean add shapes: component2:solid1, component2:solid97
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid97"
'
''@ boolean add shapes: component2:solid1, component2:solid98
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid98"
'
''@ boolean add shapes: component2:solid1, component2:solid99
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid99"
'
''@ create group: meshgroup9
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Group.Add "meshgroup9", "mesh"
'
''@ set local mesh properties for: meshgroup9
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With MeshSettings
'     With .ItemMeshSettings ("group$meshgroup9")
'          .SetMeshType "Tet"
'          .Set "LayerStackup", "Automatic"
'          .Set "MaterialIndependent", 0
'          .Set "OctreeSizeFaces", "0"
'          .Set "PatchIndependent", 0
'          .Set "Size", "100"
'     End With
'End With
'
''@ add items to group: "meshgroup9"
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Group.AddItem "solid$component2:solid1", "meshgroup9"
'
''@ delete component: component2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Component.Delete "component2"
'
''@ set mesh properties (Tetrahedral)
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With Mesh 
'     .MeshType "Tetrahedral" 
'     .SetCreator "High Frequency"
'End With 
'With MeshSettings 
'     .SetMeshType "Tet" 
'     .Set "Version", 1%
'     'MAX CELL - WAVELENGTH REFINEMENT 
'     .Set "StepsPerWaveNear", "6" 
'     .Set "StepsPerWaveFar", "6" 
'     .Set "PhaseErrorNear", "0.02" 
'     .Set "PhaseErrorFar", "0.02" 
'     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
'     'MAX CELL - GEOMETRY REFINEMENT 
'     .Set "StepsPerBoxNear", "5" 
'     .Set "StepsPerBoxFar", "1" 
'     .Set "ModelBoxDescrNear", "maxedge" 
'     .Set "ModelBoxDescrFar", "maxedge" 
'     'MIN CELL 
'     .Set "UseRatioLimit", "0" 
'     .Set "RatioLimit", "100" 
'     .Set "MinStep", "0" 
'     'MESHING METHOD 
'     .SetMeshType "Unstr" 
'     .Set "Method", "0" 
'End With 
'With MeshSettings 
'     .SetMeshType "Tet" 
'     .Set "CurvatureOrder", "1" 
'     .Set "CurvatureOrderPolicy", "off" 
'     .Set "CurvRefinementControl", "NormalTolerance" 
'     .Set "NormalTolerance", "22.5" 
'     .Set "SrfMeshGradation", "2" 
'     .Set "SrfMeshOptimization", "1" 
'End With 
'With MeshSettings 
'     .SetMeshType "Unstr" 
'     .Set "UseMaterials",  "1" 
'End With 
'With MeshSettings 
'     .SetMeshType "Tet" 
'     .Set "UseAnisoCurveRefinement", "1" 
'     .Set "UseSameSrfAndVolMeshGradation", "1" 
'     .Set "VolMeshGradation", "2" 
'     .Set "VolMeshOptimization", "1" 
'End With 
'With MeshSettings 
'     .SetMeshType "Unstr" 
'     .Set "SmallFeatureSize", "0" 
'     .Set "CoincidenceTolerance", "1e-006" 
'     .Set "SelfIntersectionCheck", "1" 
'     .Set "OptimizeForPlanarStructures", "0" 
'End With 
'With Mesh 
'     .SetParallelMesherMode "Tet", "maximum" 
'     .SetMaxParallelMesherThreads "Tet", "1" 
'End With
'
''@ boolean add shapes: component2:solid1, component2:solid10
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid10"
'
''@ boolean add shapes: component2:solid1, component2:solid100
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid100"
'
''@ boolean add shapes: component2:solid1, component2:solid101
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid101"
'
''@ boolean add shapes: component2:solid1, component2:solid102
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid102"
'
''@ boolean add shapes: component2:solid1, component2:solid103
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid103"
'
''@ boolean add shapes: component2:solid1, component2:solid104
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid104"
'
''@ boolean add shapes: component2:solid1, component2:solid105
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid105"
'
''@ boolean add shapes: component2:solid1, component2:solid106
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid106"
'
''@ boolean add shapes: component2:solid1, component2:solid107
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid107"
'
''@ boolean add shapes: component2:solid1, component2:solid108
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid108"
'
''@ boolean add shapes: component2:solid1, component2:solid109
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid109"
'
''@ boolean add shapes: component2:solid1, component2:solid11
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid11"
'
''@ boolean add shapes: component2:solid1, component2:solid110
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid110"
'
''@ boolean add shapes: component2:solid1, component2:solid111
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid111"
'
''@ boolean add shapes: component2:solid1, component2:solid112
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid112"
'
''@ boolean add shapes: component2:solid1, component2:solid113
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid113"
'
''@ boolean add shapes: component2:solid1, component2:solid114
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid114"
'
''@ boolean add shapes: component2:solid1, component2:solid115
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid115"
'
''@ boolean add shapes: component2:solid1, component2:solid116
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid116"
'
''@ boolean add shapes: component2:solid1, component2:solid117
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid117"
'
''@ boolean add shapes: component2:solid1, component2:solid118
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid118"
'
''@ boolean add shapes: component2:solid1, component2:solid119
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid119"
'
''@ boolean add shapes: component2:solid1, component2:solid12
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid12"
'
''@ boolean add shapes: component2:solid1, component2:solid120
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid120"
'
''@ boolean add shapes: component2:solid1, component2:solid121
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid121"
'
''@ boolean add shapes: component2:solid1, component2:solid122
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid122"
'
''@ boolean add shapes: component2:solid1, component2:solid123
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid123"
'
''@ boolean add shapes: component2:solid1, component2:solid124
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid124"
'
''@ boolean add shapes: component2:solid1, component2:solid125
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid125"
'
''@ boolean add shapes: component2:solid1, component2:solid126
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid126"
'
''@ boolean add shapes: component2:solid1, component2:solid127
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid127"
'
''@ boolean add shapes: component2:solid1, component2:solid128
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid128"
'
''@ boolean add shapes: component2:solid1, component2:solid129
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid129"
'
''@ boolean add shapes: component2:solid1, component2:solid13
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid13"
'
''@ boolean add shapes: component2:solid1, component2:solid130
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid130"
'
''@ boolean add shapes: component2:solid1, component2:solid131
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid131"
'
''@ boolean add shapes: component2:solid1, component2:solid132
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid132"
'
''@ boolean add shapes: component2:solid1, component2:solid133
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid133"
'
''@ boolean add shapes: component2:solid1, component2:solid134
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid134"
'
''@ boolean add shapes: component2:solid1, component2:solid135
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid135"
'
''@ boolean add shapes: component2:solid1, component2:solid136
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid136"
'
''@ boolean add shapes: component2:solid1, component2:solid137
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid137"
'
''@ boolean add shapes: component2:solid1, component2:solid138
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid138"
'
''@ boolean add shapes: component2:solid1, component2:solid139
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid139"
'
''@ boolean add shapes: component2:solid1, component2:solid14
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid14"
'
''@ boolean add shapes: component2:solid1, component2:solid140
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid140"
'
''@ boolean add shapes: component2:solid1, component2:solid141
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid141"
'
''@ boolean add shapes: component2:solid1, component2:solid142
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid142"
'
''@ boolean add shapes: component2:solid1, component2:solid143
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid143"
'
''@ boolean add shapes: component2:solid1, component2:solid144
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid144"
'
''@ boolean add shapes: component2:solid1, component2:solid145
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid145"
'
''@ boolean add shapes: component2:solid1, component2:solid146
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid146"
'
''@ boolean add shapes: component2:solid1, component2:solid147
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid147"
'
''@ boolean add shapes: component2:solid1, component2:solid148
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid148"
'
''@ boolean add shapes: component2:solid1, component2:solid149
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid149"
'
''@ boolean add shapes: component2:solid1, component2:solid15
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid15"
'
''@ boolean add shapes: component2:solid1, component2:solid150
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid150"
'
''@ boolean add shapes: component2:solid1, component2:solid151
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid151"
'
''@ boolean add shapes: component2:solid1, component2:solid152
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid152"
'
''@ boolean add shapes: component2:solid1, component2:solid153
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid153"
'
''@ boolean add shapes: component2:solid1, component2:solid154
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid154"
'
''@ boolean add shapes: component2:solid1, component2:solid155
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid155"
'
''@ boolean add shapes: component2:solid1, component2:solid156
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid156"
'
''@ boolean add shapes: component2:solid1, component2:solid157
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid157"
'
''@ boolean add shapes: component2:solid1, component2:solid158
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid158"
'
''@ boolean add shapes: component2:solid1, component2:solid159
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid159"
'
''@ boolean add shapes: component2:solid1, component2:solid16
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid16"
'
''@ boolean add shapes: component2:solid1, component2:solid160
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid160"
'
''@ boolean add shapes: component2:solid1, component2:solid161
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid161"
'
''@ boolean add shapes: component2:solid1, component2:solid162
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid162"
'
''@ boolean add shapes: component2:solid1, component2:solid163
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid163"
'
''@ boolean add shapes: component2:solid1, component2:solid164
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid164"
'
''@ boolean add shapes: component2:solid1, component2:solid165
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid165"
'
''@ boolean add shapes: component2:solid1, component2:solid166
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid166"
'
''@ boolean add shapes: component2:solid1, component2:solid167
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid167"
'
''@ boolean add shapes: component2:solid1, component2:solid168
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid168"
'
''@ boolean add shapes: component2:solid1, component2:solid169
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid169"
'
''@ boolean add shapes: component2:solid1, component2:solid17
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid17"
'
''@ boolean add shapes: component2:solid1, component2:solid170
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid170"
'
''@ boolean add shapes: component2:solid1, component2:solid171
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid171"
'
''@ boolean add shapes: component2:solid1, component2:solid172
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid172"
'
''@ boolean add shapes: component2:solid1, component2:solid173
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid173"
'
''@ boolean add shapes: component2:solid1, component2:solid174
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid174"
'
''@ boolean add shapes: component2:solid1, component2:solid175
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid175"
'
''@ boolean add shapes: component2:solid1, component2:solid176
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid176"
'
''@ boolean add shapes: component2:solid1, component2:solid177
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid177"
'
''@ boolean add shapes: component2:solid1, component2:solid178
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid178"
'
''@ boolean add shapes: component2:solid1, component2:solid179
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid179"
'
''@ boolean add shapes: component2:solid1, component2:solid18
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid18"
'
''@ boolean add shapes: component2:solid1, component2:solid180
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid180"
'
''@ boolean add shapes: component2:solid1, component2:solid181
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid181"
'
''@ boolean add shapes: component2:solid1, component2:solid182
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid182"
'
''@ boolean add shapes: component2:solid1, component2:solid183
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid183"
'
''@ boolean add shapes: component2:solid1, component2:solid184
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid184"
'
''@ boolean add shapes: component2:solid1, component2:solid185
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid185"
'
''@ boolean add shapes: component2:solid1, component2:solid186
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid186"
'
''@ boolean add shapes: component2:solid1, component2:solid187
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid187"
'
''@ boolean add shapes: component2:solid1, component2:solid188
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid188"
'
''@ boolean add shapes: component2:solid1, component2:solid189
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid189"
'
''@ boolean add shapes: component2:solid1, component2:solid19
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid19"
'
''@ boolean add shapes: component2:solid1, component2:solid190
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid190"
'
''@ boolean add shapes: component2:solid1, component2:solid191
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid191"
'
''@ boolean add shapes: component2:solid1, component2:solid192
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid192"
'
''@ boolean add shapes: component2:solid1, component2:solid193
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid193"
'
''@ boolean add shapes: component2:solid1, component2:solid194
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid194"
'
''@ boolean add shapes: component2:solid1, component2:solid195
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid195"
'
''@ boolean add shapes: component2:solid1, component2:solid196
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid196"
'
''@ boolean add shapes: component2:solid1, component2:solid197
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid197"
'
''@ boolean add shapes: component2:solid1, component2:solid198
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid198"
'
''@ boolean add shapes: component2:solid1, component2:solid199
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid199"
'
''@ boolean add shapes: component2:solid1, component2:solid2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid2"
'
''@ boolean add shapes: component2:solid1, component2:solid20
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid20"
'
''@ boolean add shapes: component2:solid1, component2:solid200
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid200"
'
''@ boolean add shapes: component2:solid1, component2:solid201
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid201"
'
''@ boolean add shapes: component2:solid1, component2:solid202
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid202"
'
''@ boolean add shapes: component2:solid1, component2:solid203
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid203"
'
''@ boolean add shapes: component2:solid1, component2:solid204
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid204"
'
''@ boolean add shapes: component2:solid1, component2:solid205
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid205"
'
''@ boolean add shapes: component2:solid1, component2:solid206
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid206"
'
''@ boolean add shapes: component2:solid1, component2:solid207
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid207"
'
''@ boolean add shapes: component2:solid1, component2:solid208
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid208"
'
''@ boolean add shapes: component2:solid1, component2:solid209
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid209"
'
''@ boolean add shapes: component2:solid1, component2:solid21
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid21"
'
''@ boolean add shapes: component2:solid1, component2:solid210
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid210"
'
''@ boolean add shapes: component2:solid1, component2:solid211
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid211"
'
''@ boolean add shapes: component2:solid1, component2:solid212
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid212"
'
''@ boolean add shapes: component2:solid1, component2:solid213
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid213"
'
''@ boolean add shapes: component2:solid1, component2:solid214
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid214"
'
''@ boolean add shapes: component2:solid1, component2:solid215
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid215"
'
''@ boolean add shapes: component2:solid1, component2:solid216
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid216"
'
''@ boolean add shapes: component2:solid1, component2:solid217
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid217"
'
''@ boolean add shapes: component2:solid1, component2:solid218
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid218"
'
''@ boolean add shapes: component2:solid1, component2:solid219
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid219"
'
''@ boolean add shapes: component2:solid1, component2:solid22
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid22"
'
''@ boolean add shapes: component2:solid1, component2:solid220
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid220"
'
''@ boolean add shapes: component2:solid1, component2:solid221
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid221"
'
''@ boolean add shapes: component2:solid1, component2:solid222
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid222"
'
''@ boolean add shapes: component2:solid1, component2:solid223
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid223"
'
''@ boolean add shapes: component2:solid1, component2:solid224
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid224"
'
''@ boolean add shapes: component2:solid1, component2:solid225
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid225"
'
''@ boolean add shapes: component2:solid1, component2:solid226
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid226"
'
''@ boolean add shapes: component2:solid1, component2:solid227
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid227"
'
''@ boolean add shapes: component2:solid1, component2:solid228
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid228"
'
''@ boolean add shapes: component2:solid1, component2:solid229
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid229"
'
''@ boolean add shapes: component2:solid1, component2:solid23
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid23"
'
''@ boolean add shapes: component2:solid1, component2:solid230
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid230"
'
''@ boolean add shapes: component2:solid1, component2:solid231
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid231"
'
''@ boolean add shapes: component2:solid1, component2:solid232
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid232"
'
''@ boolean add shapes: component2:solid1, component2:solid233
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid233"
'
''@ boolean add shapes: component2:solid1, component2:solid234
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid234"
'
''@ boolean add shapes: component2:solid1, component2:solid235
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid235"
'
''@ boolean add shapes: component2:solid1, component2:solid236
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid236"
'
''@ boolean add shapes: component2:solid1, component2:solid237
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid237"
'
''@ boolean add shapes: component2:solid1, component2:solid238
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid238"
'
''@ boolean add shapes: component2:solid1, component2:solid239
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid239"
'
''@ boolean add shapes: component2:solid1, component2:solid24
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid24"
'
''@ boolean add shapes: component2:solid1, component2:solid240
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid240"
'
''@ boolean add shapes: component2:solid1, component2:solid241
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid241"
'
''@ boolean add shapes: component2:solid1, component2:solid242
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid242"
'
''@ boolean add shapes: component2:solid1, component2:solid243
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid243"
'
''@ boolean add shapes: component2:solid1, component2:solid244
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid244"
'
''@ boolean add shapes: component2:solid1, component2:solid245
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid245"
'
''@ boolean add shapes: component2:solid1, component2:solid246
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid246"
'
''@ boolean add shapes: component2:solid1, component2:solid247
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid247"
'
''@ boolean add shapes: component2:solid1, component2:solid248
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid248"
'
''@ boolean add shapes: component2:solid1, component2:solid249
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid249"
'
''@ boolean add shapes: component2:solid1, component2:solid25
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid25"
'
''@ boolean add shapes: component2:solid1, component2:solid250
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid250"
'
''@ boolean add shapes: component2:solid1, component2:solid251
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid251"
'
''@ boolean add shapes: component2:solid1, component2:solid252
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid252"
'
''@ boolean add shapes: component2:solid1, component2:solid253
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid253"
'
''@ boolean add shapes: component2:solid1, component2:solid254
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid254"
'
''@ boolean add shapes: component2:solid1, component2:solid255
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid255"
'
''@ boolean add shapes: component2:solid1, component2:solid256
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid256"
'
''@ boolean add shapes: component2:solid1, component2:solid257
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid257"
'
''@ boolean add shapes: component2:solid1, component2:solid258
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid258"
'
''@ boolean add shapes: component2:solid1, component2:solid259
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid259"
'
''@ boolean add shapes: component2:solid1, component2:solid26
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid26"
'
''@ boolean add shapes: component2:solid1, component2:solid260
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid260"
'
''@ boolean add shapes: component2:solid1, component2:solid261
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid261"
'
''@ boolean add shapes: component2:solid1, component2:solid262
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid262"
'
''@ boolean add shapes: component2:solid1, component2:solid263
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid263"
'
''@ boolean add shapes: component2:solid1, component2:solid264
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid264"
'
''@ boolean add shapes: component2:solid1, component2:solid265
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid265"
'
''@ boolean add shapes: component2:solid1, component2:solid266
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid266"
'
''@ boolean add shapes: component2:solid1, component2:solid267
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid267"
'
''@ boolean add shapes: component2:solid1, component2:solid268
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid268"
'
''@ boolean add shapes: component2:solid1, component2:solid269
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid269"
'
''@ boolean add shapes: component2:solid1, component2:solid27
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid27"
'
''@ boolean add shapes: component2:solid1, component2:solid270
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid270"
'
''@ boolean add shapes: component2:solid1, component2:solid271
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid271"
'
''@ boolean add shapes: component2:solid1, component2:solid272
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid272"
'
''@ boolean add shapes: component2:solid1, component2:solid273
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid273"
'
''@ boolean add shapes: component2:solid1, component2:solid274
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid274"
'
''@ boolean add shapes: component2:solid1, component2:solid275
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid275"
'
''@ boolean add shapes: component2:solid1, component2:solid276
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid276"
'
''@ boolean add shapes: component2:solid1, component2:solid277
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid277"
'
''@ boolean add shapes: component2:solid1, component2:solid278
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid278"
'
''@ boolean add shapes: component2:solid1, component2:solid279
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid279"
'
''@ boolean add shapes: component2:solid1, component2:solid28
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid28"
'
''@ boolean add shapes: component2:solid1, component2:solid280
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid280"
'
''@ boolean add shapes: component2:solid1, component2:solid281
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid281"
'
''@ boolean add shapes: component2:solid1, component2:solid282
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid282"
'
''@ boolean add shapes: component2:solid1, component2:solid283
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid283"
'
''@ boolean add shapes: component2:solid1, component2:solid284
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid284"
'
''@ boolean add shapes: component2:solid1, component2:solid285
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid285"
'
''@ boolean add shapes: component2:solid1, component2:solid286
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid286"
'
''@ boolean add shapes: component2:solid1, component2:solid287
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid287"
'
''@ boolean add shapes: component2:solid1, component2:solid288
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid288"
'
''@ boolean add shapes: component2:solid1, component2:solid289
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid289"
'
''@ boolean add shapes: component2:solid1, component2:solid29
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid29"
'
''@ boolean add shapes: component2:solid1, component2:solid290
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid290"
'
''@ boolean add shapes: component2:solid1, component2:solid291
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid291"
'
''@ boolean add shapes: component2:solid1, component2:solid292
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid292"
'
''@ boolean add shapes: component2:solid1, component2:solid293
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid293"
'
''@ boolean add shapes: component2:solid1, component2:solid294
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid294"
'
''@ boolean add shapes: component2:solid1, component2:solid295
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid295"
'
''@ boolean add shapes: component2:solid1, component2:solid296
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid296"
'
''@ boolean add shapes: component2:solid1, component2:solid297
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid297"
'
''@ boolean add shapes: component2:solid1, component2:solid298
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid298"
'
''@ boolean add shapes: component2:solid1, component2:solid299
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid299"
'
''@ boolean add shapes: component2:solid1, component2:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid3"
'
''@ boolean add shapes: component2:solid1, component2:solid30
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid30"
'
''@ boolean add shapes: component2:solid1, component2:solid300
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid300"
'
''@ boolean add shapes: component2:solid1, component2:solid301
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid301"
'
''@ boolean add shapes: component2:solid1, component2:solid302
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid302"
'
''@ boolean add shapes: component2:solid1, component2:solid303
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid303"
'
''@ boolean add shapes: component2:solid1, component2:solid304
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid304"
'
''@ boolean add shapes: component2:solid1, component2:solid305
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid305"
'
''@ boolean add shapes: component2:solid1, component2:solid306
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid306"
'
''@ boolean add shapes: component2:solid1, component2:solid307
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid307"
'
''@ boolean add shapes: component2:solid1, component2:solid308
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid308"
'
''@ boolean add shapes: component2:solid1, component2:solid309
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid309"
'
''@ boolean add shapes: component2:solid1, component2:solid31
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid31"
'
''@ boolean add shapes: component2:solid1, component2:solid310
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid310"
'
''@ boolean add shapes: component2:solid1, component2:solid311
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid311"
'
''@ boolean add shapes: component2:solid1, component2:solid312
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid312"
'
''@ boolean add shapes: component2:solid1, component2:solid313
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid313"
'
''@ boolean add shapes: component2:solid1, component2:solid314
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid314"
'
''@ boolean add shapes: component2:solid1, component2:solid315
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid315"
'
''@ boolean add shapes: component2:solid1, component2:solid316
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid316"
'
''@ boolean add shapes: component2:solid1, component2:solid317
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid317"
'
''@ boolean add shapes: component2:solid1, component2:solid318
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid318"
'
''@ boolean add shapes: component2:solid1, component2:solid319
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid319"
'
''@ boolean add shapes: component2:solid1, component2:solid32
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid32"
'
''@ boolean add shapes: component2:solid1, component2:solid320
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid320"
'
''@ boolean add shapes: component2:solid1, component2:solid321
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid321"
'
''@ boolean add shapes: component2:solid1, component2:solid322
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid322"
'
''@ boolean add shapes: component2:solid1, component2:solid323
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid323"
'
''@ boolean add shapes: component2:solid1, component2:solid324
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid324"
'
''@ boolean add shapes: component2:solid1, component2:solid325
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid325"
'
''@ boolean add shapes: component2:solid1, component2:solid326
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid326"
'
''@ boolean add shapes: component2:solid1, component2:solid327
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid327"
'
''@ boolean add shapes: component2:solid1, component2:solid328
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid328"
'
''@ boolean add shapes: component2:solid1, component2:solid329
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid329"
'
''@ boolean add shapes: component2:solid1, component2:solid33
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid33"
'
''@ boolean add shapes: component2:solid1, component2:solid330
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid330"
'
''@ boolean add shapes: component2:solid1, component2:solid331
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid331"
'
''@ boolean add shapes: component2:solid1, component2:solid332
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid332"
'
''@ boolean add shapes: component2:solid1, component2:solid333
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid333"
'
''@ boolean add shapes: component2:solid1, component2:solid334
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid334"
'
''@ boolean add shapes: component2:solid1, component2:solid335
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid335"
'
''@ boolean add shapes: component2:solid1, component2:solid336
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid336"
'
''@ boolean add shapes: component2:solid1, component2:solid337
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid337"
'
''@ boolean add shapes: component2:solid1, component2:solid338
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid338"
'
''@ boolean add shapes: component2:solid1, component2:solid339
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid339"
'
''@ boolean add shapes: component2:solid1, component2:solid34
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid34"
'
''@ boolean add shapes: component2:solid1, component2:solid340
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid340"
'
''@ boolean add shapes: component2:solid1, component2:solid341
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid341"
'
''@ boolean add shapes: component2:solid1, component2:solid342
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid342"
'
''@ boolean add shapes: component2:solid1, component2:solid343
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid343"
'
''@ boolean add shapes: component2:solid1, component2:solid344
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid344"
'
''@ boolean add shapes: component2:solid1, component2:solid345
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid345"
'
''@ boolean add shapes: component2:solid1, component2:solid346
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid346"
'
''@ boolean add shapes: component2:solid1, component2:solid347
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid347"
'
''@ boolean add shapes: component2:solid1, component2:solid348
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid348"
'
''@ boolean add shapes: component2:solid1, component2:solid349
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid349"
'
''@ boolean add shapes: component2:solid1, component2:solid35
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid35"
'
''@ boolean add shapes: component2:solid1, component2:solid350
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid350"
'
''@ boolean add shapes: component2:solid1, component2:solid351
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid351"
'
''@ boolean add shapes: component2:solid1, component2:solid352
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid352"
'
''@ boolean add shapes: component2:solid1, component2:solid353
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid353"
'
''@ boolean add shapes: component2:solid1, component2:solid354
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid354"
'
''@ boolean add shapes: component2:solid1, component2:solid355
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid355"
'
''@ boolean add shapes: component2:solid1, component2:solid356
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid356"
'
''@ boolean add shapes: component2:solid1, component2:solid357
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid357"
'
''@ boolean add shapes: component2:solid1, component2:solid358
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid358"
'
''@ boolean add shapes: component2:solid1, component2:solid359
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid359"
'
''@ boolean add shapes: component2:solid1, component2:solid36
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid36"
'
''@ boolean add shapes: component2:solid1, component2:solid360
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid360"
'
''@ boolean add shapes: component2:solid1, component2:solid361
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid361"
'
''@ boolean add shapes: component2:solid1, component2:solid362
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid362"
'
''@ boolean add shapes: component2:solid1, component2:solid363
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid363"
'
''@ boolean add shapes: component2:solid1, component2:solid364
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid364"
'
''@ boolean add shapes: component2:solid1, component2:solid365
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid365"
'
''@ boolean add shapes: component2:solid1, component2:solid366
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid366"
'
''@ boolean add shapes: component2:solid1, component2:solid367
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid367"
'
''@ boolean add shapes: component2:solid1, component2:solid368
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid368"
'
''@ boolean add shapes: component2:solid1, component2:solid369
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid369"
'
''@ boolean add shapes: component2:solid1, component2:solid37
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid37"
'
''@ boolean add shapes: component2:solid1, component2:solid370
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid370"
'
''@ boolean add shapes: component2:solid1, component2:solid371
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid371"
'
''@ boolean add shapes: component2:solid1, component2:solid372
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid372"
'
''@ boolean add shapes: component2:solid1, component2:solid373
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid373"
'
''@ boolean add shapes: component2:solid1, component2:solid374
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid374"
'
''@ boolean add shapes: component2:solid1, component2:solid375
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid375"
'
''@ boolean add shapes: component2:solid1, component2:solid376
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid376"
'
''@ boolean add shapes: component2:solid1, component2:solid377
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid377"
'
''@ boolean add shapes: component2:solid1, component2:solid378
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid378"
'
''@ boolean add shapes: component2:solid1, component2:solid379
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid379"
'
''@ boolean add shapes: component2:solid1, component2:solid38
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid38"
'
''@ boolean add shapes: component2:solid1, component2:solid380
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid380"
'
''@ boolean add shapes: component2:solid1, component2:solid381
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid381"
'
''@ boolean add shapes: component2:solid1, component2:solid382
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid382"
'
''@ boolean add shapes: component2:solid1, component2:solid383
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid383"
'
''@ boolean add shapes: component2:solid1, component2:solid384
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid384"
'
''@ boolean add shapes: component2:solid1, component2:solid385
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid385"
'
''@ boolean add shapes: component2:solid1, component2:solid386
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid386"
'
''@ boolean add shapes: component2:solid1, component2:solid387
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid387"
'
''@ boolean add shapes: component2:solid1, component2:solid388
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid388"
'
''@ boolean add shapes: component2:solid1, component2:solid389
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid389"
'
''@ boolean add shapes: component2:solid1, component2:solid39
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid39"
'
''@ boolean add shapes: component2:solid1, component2:solid390
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid390"
'
''@ boolean add shapes: component2:solid1, component2:solid391
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid391"
'
''@ boolean add shapes: component2:solid1, component2:solid392
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid392"
'
''@ boolean add shapes: component2:solid1, component2:solid393
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid393"
'
''@ boolean add shapes: component2:solid1, component2:solid394
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid394"
'
''@ boolean add shapes: component2:solid1, component2:solid395
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid395"
'
''@ boolean add shapes: component2:solid1, component2:solid396
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid396"
'
''@ boolean add shapes: component2:solid1, component2:solid397
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid397"
'
''@ boolean add shapes: component2:solid1, component2:solid398
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid398"
'
''@ boolean add shapes: component2:solid1, component2:solid399
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid399"
'
''@ boolean add shapes: component2:solid1, component2:solid4
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid4"
'
''@ boolean add shapes: component2:solid1, component2:solid40
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid40"
'
''@ boolean add shapes: component2:solid1, component2:solid400
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid400"
'
''@ boolean add shapes: component2:solid1, component2:solid401
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid401"
'
''@ boolean add shapes: component2:solid1, component2:solid402
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid402"
'
''@ boolean add shapes: component2:solid1, component2:solid403
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid403"
'
''@ boolean add shapes: component2:solid1, component2:solid404
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid404"
'
''@ boolean add shapes: component2:solid1, component2:solid405
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid405"
'
''@ boolean add shapes: component2:solid1, component2:solid406
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid406"
'
''@ boolean add shapes: component2:solid1, component2:solid407
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid407"
'
''@ boolean add shapes: component2:solid1, component2:solid408
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid408"
'
''@ boolean add shapes: component2:solid1, component2:solid409
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid409"
'
''@ boolean add shapes: component2:solid1, component2:solid41
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid41"
'
''@ boolean add shapes: component2:solid1, component2:solid410
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid410"
'
''@ boolean add shapes: component2:solid1, component2:solid411
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid411"
'
''@ boolean add shapes: component2:solid1, component2:solid412
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid412"
'
''@ boolean add shapes: component2:solid1, component2:solid413
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid413"
'
''@ boolean add shapes: component2:solid1, component2:solid414
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid414"
'
''@ boolean add shapes: component2:solid1, component2:solid415
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid415"
'
''@ boolean add shapes: component2:solid1, component2:solid416
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid416"
'
''@ boolean add shapes: component2:solid1, component2:solid417
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid417"
'
''@ boolean add shapes: component2:solid1, component2:solid418
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid418"
'
''@ boolean add shapes: component2:solid1, component2:solid419
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid419"
'
''@ boolean add shapes: component2:solid1, component2:solid42
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid42"
'
''@ boolean add shapes: component2:solid1, component2:solid420
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid420"
'
''@ boolean add shapes: component2:solid1, component2:solid421
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid421"
'
''@ boolean add shapes: component2:solid1, component2:solid422
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid422"
'
''@ boolean add shapes: component2:solid1, component2:solid423
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid423"
'
''@ boolean add shapes: component2:solid1, component2:solid424
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid424"
'
''@ boolean add shapes: component2:solid1, component2:solid425
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid425"
'
''@ boolean add shapes: component2:solid1, component2:solid426
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid426"
'
''@ boolean add shapes: component2:solid1, component2:solid427
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid427"
'
''@ boolean add shapes: component2:solid1, component2:solid428
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid428"
'
''@ boolean add shapes: component2:solid1, component2:solid429
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid429"
'
''@ boolean add shapes: component2:solid1, component2:solid43
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid43"
'
''@ boolean add shapes: component2:solid1, component2:solid430
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid430"
'
''@ boolean add shapes: component2:solid1, component2:solid431
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid431"
'
''@ boolean add shapes: component2:solid1, component2:solid432
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid432"
'
''@ boolean add shapes: component2:solid1, component2:solid433
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid433"
'
''@ boolean add shapes: component2:solid1, component2:solid434
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid434"
'
''@ boolean add shapes: component2:solid1, component2:solid435
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid435"
'
''@ boolean add shapes: component2:solid1, component2:solid436
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid436"
'
''@ boolean add shapes: component2:solid1, component2:solid437
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid437"
'
''@ boolean add shapes: component2:solid1, component2:solid438
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid438"
'
''@ boolean add shapes: component2:solid1, component2:solid439
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid439"
'
''@ boolean add shapes: component2:solid1, component2:solid44
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid44"
'
''@ boolean add shapes: component2:solid1, component2:solid440
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid440"
'
''@ boolean add shapes: component2:solid1, component2:solid441
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid441"
'
''@ boolean add shapes: component2:solid1, component2:solid442
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid442"
'
''@ boolean add shapes: component2:solid1, component2:solid443
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid443"
'
''@ boolean add shapes: component2:solid1, component2:solid444
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid444"
'
''@ boolean add shapes: component2:solid1, component2:solid445
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid445"
'
''@ boolean add shapes: component2:solid1, component2:solid446
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid446"
'
''@ boolean add shapes: component2:solid1, component2:solid447
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid447"
'
''@ boolean add shapes: component2:solid1, component2:solid448
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid448"
'
''@ boolean add shapes: component2:solid1, component2:solid449
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid449"
'
''@ boolean add shapes: component2:solid1, component2:solid45
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid45"
'
''@ boolean add shapes: component2:solid1, component2:solid450
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid450"
'
''@ boolean add shapes: component2:solid1, component2:solid451
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid451"
'
''@ boolean add shapes: component2:solid1, component2:solid452
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid452"
'
''@ boolean add shapes: component2:solid1, component2:solid453
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid453"
'
''@ boolean add shapes: component2:solid1, component2:solid454
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid454"
'
''@ boolean add shapes: component2:solid1, component2:solid455
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid455"
'
''@ boolean add shapes: component2:solid1, component2:solid456
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid456"
'
''@ boolean add shapes: component2:solid1, component2:solid457
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid457"
'
''@ boolean add shapes: component2:solid1, component2:solid458
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid458"
'
''@ boolean add shapes: component2:solid1, component2:solid459
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid459"
'
''@ boolean add shapes: component2:solid1, component2:solid46
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid46"
'
''@ boolean add shapes: component2:solid1, component2:solid460
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid460"
'
''@ boolean add shapes: component2:solid1, component2:solid461
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid461"
'
''@ boolean add shapes: component2:solid1, component2:solid462
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid462"
'
''@ boolean add shapes: component2:solid1, component2:solid463
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid463"
'
''@ boolean add shapes: component2:solid1, component2:solid464
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid464"
'
''@ boolean add shapes: component2:solid1, component2:solid465
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid465"
'
''@ boolean add shapes: component2:solid1, component2:solid466
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid466"
'
''@ boolean add shapes: component2:solid1, component2:solid467
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid467"
'
''@ boolean add shapes: component2:solid1, component2:solid468
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid468"
'
''@ boolean add shapes: component2:solid1, component2:solid469
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid469"
'
''@ boolean add shapes: component2:solid1, component2:solid47
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid47"
'
''@ boolean add shapes: component2:solid1, component2:solid470
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid470"
'
''@ boolean add shapes: component2:solid1, component2:solid471
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid471"
'
''@ boolean add shapes: component2:solid1, component2:solid472
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid472"
'
''@ boolean add shapes: component2:solid1, component2:solid473
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid473"
'
''@ boolean add shapes: component2:solid1, component2:solid474
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid474"
'
''@ boolean add shapes: component2:solid1, component2:solid475
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid475"
'
''@ boolean add shapes: component2:solid1, component2:solid476
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid476"
'
''@ boolean add shapes: component2:solid1, component2:solid477
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid477"
'
''@ boolean add shapes: component2:solid1, component2:solid478
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid478"
'
''@ boolean add shapes: component2:solid1, component2:solid479
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid479"
'
''@ boolean add shapes: component2:solid1, component2:solid48
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid48"
'
''@ boolean add shapes: component2:solid1, component2:solid480
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid480"
'
''@ boolean add shapes: component2:solid1, component2:solid481
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid481"
'
''@ boolean add shapes: component2:solid1, component2:solid482
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid482"
'
''@ boolean add shapes: component2:solid1, component2:solid483
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid483"
'
''@ boolean add shapes: component2:solid1, component2:solid484
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid484"
'
''@ boolean add shapes: component2:solid1, component2:solid485
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid485"
'
''@ boolean add shapes: component2:solid1, component2:solid486
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid486"
'
''@ boolean add shapes: component2:solid1, component2:solid487
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid487"
'
''@ boolean add shapes: component2:solid1, component2:solid488
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid488"
'
''@ boolean add shapes: component2:solid1, component2:solid489
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid489"
'
''@ boolean add shapes: component2:solid1, component2:solid49
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid49"
'
''@ boolean add shapes: component2:solid1, component2:solid490
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid490"
'
''@ boolean add shapes: component2:solid1, component2:solid491
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid491"
'
''@ boolean add shapes: component2:solid1, component2:solid492
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid492"
'
''@ boolean add shapes: component2:solid1, component2:solid493
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid493"
'
''@ boolean add shapes: component2:solid1, component2:solid494
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid494"
'
''@ boolean add shapes: component2:solid1, component2:solid495
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid495"
'
''@ boolean add shapes: component2:solid1, component2:solid496
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid496"
'
''@ boolean add shapes: component2:solid1, component2:solid497
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid497"
'
''@ boolean add shapes: component2:solid1, component2:solid498
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid498"
'
''@ boolean add shapes: component2:solid1, component2:solid499
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid499"
'
''@ boolean add shapes: component2:solid1, component2:solid5
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid5"
'
''@ boolean add shapes: component2:solid1, component2:solid50
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid50"
'
''@ boolean add shapes: component2:solid1, component2:solid500
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid500"
'
''@ boolean add shapes: component2:solid1, component2:solid501
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid501"
'
''@ boolean add shapes: component2:solid1, component2:solid502
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid502"
'
''@ boolean add shapes: component2:solid1, component2:solid503
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid503"
'
''@ boolean add shapes: component2:solid1, component2:solid504
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid504"
'
''@ boolean add shapes: component2:solid1, component2:solid505
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid505"
'
''@ boolean add shapes: component2:solid1, component2:solid506
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid506"
'
''@ boolean add shapes: component2:solid1, component2:solid507
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid507"
'
''@ boolean add shapes: component2:solid1, component2:solid508
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid508"
'
''@ boolean add shapes: component2:solid1, component2:solid51
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid51"
'
''@ boolean add shapes: component2:solid1, component2:solid52
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid52"
'
''@ boolean add shapes: component2:solid1, component2:solid53
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid53"
'
''@ boolean add shapes: component2:solid1, component2:solid54
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid54"
'
''@ boolean add shapes: component2:solid1, component2:solid55
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid55"
'
''@ boolean add shapes: component2:solid1, component2:solid56
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid56"
'
''@ boolean add shapes: component2:solid1, component2:solid57
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid57"
'
''@ boolean add shapes: component2:solid1, component2:solid58
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid58"
'
''@ boolean add shapes: component2:solid1, component2:solid59
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid59"
'
''@ boolean add shapes: component2:solid1, component2:solid6
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid6"
'
''@ boolean add shapes: component2:solid1, component2:solid60
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid60"
'
''@ boolean add shapes: component2:solid1, component2:solid61
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid61"
'
''@ boolean add shapes: component2:solid1, component2:solid62
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid62"
'
''@ boolean add shapes: component2:solid1, component2:solid63
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid63"
'
''@ boolean add shapes: component2:solid1, component2:solid64
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid64"
'
''@ boolean add shapes: component2:solid1, component2:solid65
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid65"
'
''@ boolean add shapes: component2:solid1, component2:solid66
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid66"
'
''@ boolean add shapes: component2:solid1, component2:solid67
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid67"
'
''@ boolean add shapes: component2:solid1, component2:solid68
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid68"
'
''@ boolean add shapes: component2:solid1, component2:solid69
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid69"
'
''@ boolean add shapes: component2:solid1, component2:solid7
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid7"
'
''@ boolean add shapes: component2:solid1, component2:solid70
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid70"
'
''@ boolean add shapes: component2:solid1, component2:solid71
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid71"
'
''@ boolean add shapes: component2:solid1, component2:solid72
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid72"
'
''@ boolean add shapes: component2:solid1, component2:solid73
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid73"
'
''@ boolean add shapes: component2:solid1, component2:solid74
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid74"
'
''@ boolean add shapes: component2:solid1, component2:solid75
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid75"
'
''@ boolean add shapes: component2:solid1, component2:solid76
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid76"
'
''@ boolean add shapes: component2:solid1, component2:solid77
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid77"
'
''@ boolean add shapes: component2:solid1, component2:solid78
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid78"
'
''@ boolean add shapes: component2:solid1, component2:solid79
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid79"
'
''@ boolean add shapes: component2:solid1, component2:solid8
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid8"
'
''@ boolean add shapes: component2:solid1, component2:solid80
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid80"
'
''@ boolean add shapes: component2:solid1, component2:solid81
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid81"
'
''@ boolean add shapes: component2:solid1, component2:solid82
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid82"
'
''@ boolean add shapes: component2:solid1, component2:solid83
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid83"
'
''@ boolean add shapes: component2:solid1, component2:solid84
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid84"
'
''@ boolean add shapes: component2:solid1, component2:solid85
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid85"
'
''@ boolean add shapes: component2:solid1, component2:solid86
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid86"
'
''@ boolean add shapes: component2:solid1, component2:solid87
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid87"
'
''@ boolean add shapes: component2:solid1, component2:solid88
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid88"
'
''@ boolean add shapes: component2:solid1, component2:solid89
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid89"
'
''@ boolean add shapes: component2:solid1, component2:solid9
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid9"
'
''@ boolean add shapes: component2:solid1, component2:solid90
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid90"
'
''@ boolean add shapes: component2:solid1, component2:solid91
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid91"
'
''@ boolean add shapes: component2:solid1, component2:solid92
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid92"
'
''@ boolean add shapes: component2:solid1, component2:solid93
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid93"
'
''@ boolean add shapes: component2:solid1, component2:solid94
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid94"
'
''@ boolean add shapes: component2:solid1, component2:solid95
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid95"
'
''@ boolean add shapes: component2:solid1, component2:solid96
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid96"
'
''@ boolean add shapes: component2:solid1, component2:solid97
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid97"
'
''@ boolean add shapes: component2:solid1, component2:solid98
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid98"
'
''@ boolean add shapes: component2:solid1, component2:solid99
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Add "component2:solid1", "component2:solid99"
'
''@ create group: meshgroup9
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Group.Add "meshgroup9", "mesh"
'
''@ set local mesh properties for: meshgroup9
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With MeshSettings
'     With .ItemMeshSettings ("group$meshgroup9")
'          .SetMeshType "Tet"
'          .Set "LayerStackup", "Automatic"
'          .Set "MaterialIndependent", 0
'          .Set "OctreeSizeFaces", "0"
'          .Set "PatchIndependent", 0
'          .Set "Size", "100"
'     End With
'End With
'
''@ add items to group: "meshgroup9"
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Group.AddItem "solid$component2:solid1", "meshgroup9"
'
''@ set mesh properties (Tetrahedral)
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With Mesh 
'     .MeshType "Tetrahedral" 
'     .SetCreator "High Frequency"
'End With 
'With MeshSettings 
'     .SetMeshType "Tet" 
'     .Set "Version", 1%
'     'MAX CELL - WAVELENGTH REFINEMENT 
'     .Set "StepsPerWaveNear", "6" 
'     .Set "StepsPerWaveFar", "6" 
'     .Set "PhaseErrorNear", "0.02" 
'     .Set "PhaseErrorFar", "0.02" 
'     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
'     'MAX CELL - GEOMETRY REFINEMENT 
'     .Set "StepsPerBoxNear", "10" 
'     .Set "StepsPerBoxFar", "1" 
'     .Set "ModelBoxDescrNear", "maxedge" 
'     .Set "ModelBoxDescrFar", "maxedge" 
'     'MIN CELL 
'     .Set "UseRatioLimit", "0" 
'     .Set "RatioLimit", "100" 
'     .Set "MinStep", "0" 
'     'MESHING METHOD 
'     .SetMeshType "Unstr" 
'     .Set "Method", "0" 
'End With 
'With MeshSettings 
'     .SetMeshType "Tet" 
'     .Set "CurvatureOrder", "1" 
'     .Set "CurvatureOrderPolicy", "off" 
'     .Set "CurvRefinementControl", "NormalTolerance" 
'     .Set "NormalTolerance", "22.5" 
'     .Set "SrfMeshGradation", "2" 
'     .Set "SrfMeshOptimization", "1" 
'End With 
'With MeshSettings 
'     .SetMeshType "Unstr" 
'     .Set "UseMaterials",  "1" 
'End With 
'With MeshSettings 
'     .SetMeshType "Tet" 
'     .Set "UseAnisoCurveRefinement", "1" 
'     .Set "UseSameSrfAndVolMeshGradation", "1" 
'     .Set "VolMeshGradation", "2" 
'     .Set "VolMeshOptimization", "1" 
'End With 
'With MeshSettings 
'     .SetMeshType "Unstr" 
'     .Set "SmallFeatureSize", "0" 
'     .Set "CoincidenceTolerance", "1e-006" 
'     .Set "SelfIntersectionCheck", "1" 
'     .Set "OptimizeForPlanarStructures", "0" 
'End With 
'With Mesh 
'     .SetParallelMesherMode "Tet", "maximum" 
'     .SetMaxParallelMesherThreads "Tet", "1" 
'End With
'
''@ delete component: component2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Component.Delete "component2"
'
''@ set mesh properties (Tetrahedral)
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With Mesh 
'     .MeshType "Tetrahedral" 
'     .SetCreator "High Frequency"
'End With 
'With MeshSettings 
'     .SetMeshType "Tet" 
'     .Set "Version", 1%
'     'MAX CELL - WAVELENGTH REFINEMENT 
'     .Set "StepsPerWaveNear", "6" 
'     .Set "StepsPerWaveFar", "6" 
'     .Set "PhaseErrorNear", "0.02" 
'     .Set "PhaseErrorFar", "0.02" 
'     .Set "CellsPerWavelengthPolicy", "cellsperwavelength" 
'     'MAX CELL - GEOMETRY REFINEMENT 
'     .Set "StepsPerBoxNear", "10" 
'     .Set "StepsPerBoxFar", "1" 
'     .Set "ModelBoxDescrNear", "maxedge" 
'     .Set "ModelBoxDescrFar", "maxedge" 
'     'MIN CELL 
'     .Set "UseRatioLimit", "0" 
'     .Set "RatioLimit", "100" 
'     .Set "MinStep", "0" 
'     'MESHING METHOD 
'     .SetMeshType "Unstr" 
'     .Set "Method", "0" 
'End With 
'With MeshSettings 
'     .SetMeshType "Tet" 
'     .Set "CurvatureOrder", "1" 
'     .Set "CurvatureOrderPolicy", "off" 
'     .Set "CurvRefinementControl", "NormalTolerance" 
'     .Set "NormalTolerance", "22.5" 
'     .Set "SrfMeshGradation", "2" 
'     .Set "SrfMeshOptimization", "1" 
'End With 
'With MeshSettings 
'     .SetMeshType "Unstr" 
'     .Set "UseMaterials",  "1" 
'End With 
'With MeshSettings 
'     .SetMeshType "Tet" 
'     .Set "UseAnisoCurveRefinement", "1" 
'     .Set "UseSameSrfAndVolMeshGradation", "1" 
'     .Set "VolMeshGradation", "2" 
'     .Set "VolMeshOptimization", "1" 
'End With 
'With MeshSettings 
'     .SetMeshType "Unstr" 
'     .Set "SmallFeatureSize", "0" 
'     .Set "CoincidenceTolerance", "1e-006" 
'     .Set "SelfIntersectionCheck", "1" 
'     .Set "OptimizeForPlanarStructures", "0" 
'End With 
'With Mesh 
'     .SetParallelMesherMode "Tet", "maximum" 
'     .SetMaxParallelMesherThreads "Tet", "1" 
'End With
'
''@ delete component: component2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Component.Delete "component2"
'
''@ new component: component2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Component.New "component2"
'
''@ activate local coordinates
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'WCS.ActivateWCS "local"
'
''@ new component: component2
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Component.New "component2"
'
''@ delete shape: component2:solid1
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Delete "component2:solid1"
'
''@ define brick: component2:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With Brick
'     .Reset 
'     .Name "solid3" 
'     .Component "component2" 
'     .Material "mwgold" 
'     .Xrange "-480", "480" 
'     .Yrange "-288", "288" 
'     .Zrange "0", "50" 
'     .Create
'End With
'
''@ delete shape: component2:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Solid.Delete "component2:solid3"
'
''@ activate local coordinates
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'WCS.ActivateWCS "local"
'
''@ pick center point
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Pick.PickCenterpointFromId "component1:solid2", "1"
'
''@ activate global coordinates
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'WCS.ActivateWCS "global"
'
''@ activate local coordinates
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'WCS.ActivateWCS "local"
'
''@ align wcs with point
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'WCS.AlignWCSWithSelected "Point"
'
''@ define brick: component2:solid3
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'With Brick
'     .Reset 
'     .Name "solid3" 
'     .Component "component2" 
'     .Material "mwgold" 
'     .Xrange "-480", "480" 
'     .Yrange "-288", "288" 
'     .Zrange "0", "50" 
'     .Create
'End With
'
''@ activate local coordinates
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'WCS.ActivateWCS "local"
'
''@ pick end point
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'Pick.PickEndpointFromId "component1:solid2", "3"
'
''@ align wcs with point
'
''[VERSION]2015.0|24.0.2|20150116[/VERSION]
'WCS.AlignWCSWithSelected "Point"
'
'@ new component: component2

'[VERSION]2020.0|29.0.1|20190925[/VERSION]
Component.New "component2"

'@ pick face

'[VERSION]2020.0|29.0.1|20190925[/VERSION]
Pick.PickFaceFromId "component1:solid2", "1"

'@ pick center point

'[VERSION]2020.0|29.0.1|20190925[/VERSION]
Pick.PickCenterpointFromId "component1:solid2", "1"

'@ align wcs with point

'[VERSION]2020.0|29.0.1|20190925[/VERSION]
WCS.AlignWCSWithSelected "Point"

'@ rename material: mwgold to: drude_gold

'[VERSION]2020.0|29.0.1|20190925[/VERSION]
Material.Rename "mwgold", "drude_gold"

'@ new component: component2

'[VERSION]2020.0|29.0.1|20190925[/VERSION]
Component.New "component2" 

'@ set automatic unit cell scan angle parameter sweep for backward compatibility

'[VERSION]2025.2|34.0.1|20241216[/VERSION]
FDSolver.SetRecordUnitCellScanFarfield "Auto"

'@ allow single precision direct solver (for backward compatibility)

'[VERSION]2025.2|34.0.1|20241216[/VERSION]
FDSolver.SetAllowFloatDirectSolver "True"

'@ set keep solution coefficients mode (for backward compatibility)

'[VERSION]2025.2|34.0.1|20241216[/VERSION]
FDSolver.SetKeepSolutionCoefficients "All"

