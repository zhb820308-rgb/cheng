' CST VBA macro: import one VAE-generated 64x64 binary geometry and simulate it once.
' Assumed stack in the active CST project:
'   continuous metal backplane: z = 0 .. 100 nm
'   SiO2 spacer:               z = 100 .. 200 nm
'   patterned top metal:       z = 200 .. 250 nm

Option Explicit

Private Const GRID_SIZE As Integer = 64
Private Const PERIOD_NM As Double = 2000#
Private Const PIXEL_ZMIN_NM As Double = 200#
Private Const PIXEL_ZMAX_NM As Double = 250#
' The project batch macro uses this material name. Change only after checking
' the exact material listed in CST's Navigation Tree > Materials.
Private Const PIXEL_MATERIAL As String = "drude_gold"

Sub Main()
    Dim geometryPath As String

    geometryPath = "D:\Xcheng\vae_am\results\stability_t0025\design_01_geo.txt"

    BuildAndSimulateCandidate geometryPath
End Sub

Private Sub BuildAndSimulateCandidate(ByVal geometryPath As String)
    Dim values As Variant
    Dim j As Long
    Dim pixelCount As Long
    Dim col As Integer
    Dim row As Integer
    Dim xMin As Double
    Dim yMin As Double
    Dim pixelSize As Double

    values = ReadBinaryPixels(geometryPath)
    On Error Resume Next
    Component.Delete "vae_pattern"
    On Error GoTo 0

    pixelSize = PERIOD_NM / GRID_SIZE
    pixelCount = 0

    For j = 0 To GRID_SIZE * GRID_SIZE - 1
        If Trim(CStr(values(j))) = "1" Then
            col = j Mod GRID_SIZE
            row = j \ GRID_SIZE
            xMin = col * pixelSize - PERIOD_NM / 2#
            yMin = row * pixelSize - PERIOD_NM / 2#
            DrawPixel pixelCount + 1, xMin, yMin, pixelSize
            pixelCount = pixelCount + 1
        End If
    Next j

    If pixelCount = 0 Then
        Err.Raise vbObjectError + 1, , "Input geometry contains no active pixels."
    End If

    On Error GoTo CandidateFailure
    MergePixels pixelCount
    ConfigureFrequencySamples
    DeleteResults
    FDSolver.Start

    ReportInformationToWindow "Candidate complete. Active pixels: " & CStr(pixelCount) & ". Run export_existing_vae_results.mcr to export S-parameters."
    Exit Sub

CandidateFailure:
    ReportInformationToWindow "Candidate failed during simulation/export. Error " & CStr(Err.Number) & ": " & Err.Description
    Err.Raise Err.Number, , Err.Description
End Sub

Private Function ReadBinaryPixels(ByVal geometryPath As String) As Variant
    Dim fso As Object
    Dim fileHandle As Object
    Dim rawText As String
    Dim rawValues As Variant
    Dim values() As String
    Dim rawIndex As Long
    Dim pixelIndex As Long
    Dim value As String

    Set fso = CreateObject("Scripting.FileSystemObject")
    If Not fso.FileExists(geometryPath) Then
        Err.Raise vbObjectError + 2, , "Geometry file not found: " & geometryPath
    End If

    Set fileHandle = fso.OpenTextFile(geometryPath, 1)
    rawText = Replace(fileHandle.ReadAll, vbCrLf, vbLf)
    rawText = Replace(rawText, vbCr, vbLf)
    fileHandle.Close

    rawValues = Split(rawText, vbLf)
    ReDim values(0 To GRID_SIZE * GRID_SIZE - 1)
    pixelIndex = 0

    For rawIndex = LBound(rawValues) To UBound(rawValues)
        value = Trim(CStr(rawValues(rawIndex)))
        If Len(value) > 0 Then
            If pixelIndex >= GRID_SIZE * GRID_SIZE Then
                Err.Raise vbObjectError + 3, , "Expected 4096 pixels; found more than 4096."
            End If
            If value <> "0" And value <> "1" Then
                Err.Raise vbObjectError + 4, , "Pixel " & CStr(pixelIndex + 1) & " must be 0 or 1; found '" & value & "'."
            End If
            values(pixelIndex) = value
            pixelIndex = pixelIndex + 1
        End If
    Next rawIndex

    If pixelIndex <> GRID_SIZE * GRID_SIZE Then
        Err.Raise vbObjectError + 5, , "Expected 4096 pixels; found " & CStr(pixelIndex)
    End If

    ReadBinaryPixels = values
End Function

Private Sub DrawPixel(ByVal index As Long, ByVal xMin As Double, ByVal yMin As Double, ByVal pixelSize As Double)
    With Brick
        .Reset
        .Name "pixel_" & CStr(index)
        .Component "vae_pattern"
        .Material PIXEL_MATERIAL
        .Xrange xMin, xMin + pixelSize
        .Yrange yMin, yMin + pixelSize
        .Zrange PIXEL_ZMIN_NM, PIXEL_ZMAX_NM
        .Create
    End With
End Sub

Private Sub MergePixels(ByVal pixelCount As Long)
    Dim index As Long

    For index = 2 To pixelCount
        Solid.Add "vae_pattern:pixel_1", "vae_pattern:pixel_" & CStr(index)
    Next index
End Sub

Private Sub ConfigureFrequencySamples()
    With FDSolver
        .SetNumberOfResultDataSamples "61"
        .AddSampleInterval "40", "100", "61", "Equidistant", "True"
    End With
End Sub
