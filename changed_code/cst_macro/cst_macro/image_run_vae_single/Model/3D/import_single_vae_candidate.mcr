' CST VBA macro: import one VAE-generated 64x64 binary geometry and simulate it once.
' This uses the same material, pixel plane, and coordinate convention as the
' 100_cross dataset reference macro so their full-wave spectra are comparable.

Option Explicit

Private Const GRID_SIZE As Integer = 64
Private Const PERIOD_NM As Double = 2000#
Private Const PIXEL_ZMIN_NM As Double = 0#
Private Const PIXEL_ZMAX_NM As Double = 50#
Private Const PIXEL_MATERIAL As String = "drude_gold"
Private Const CANDIDATE_DIRECTORY As String = "D:\Xcheng\vae_am\results\inverse_100_batch_03\"
Private Const CANDIDATE_ID As String = "04"


Sub Main()
    Dim geometryPath As String

    geometryPath = CANDIDATE_DIRECTORY & "design_" & CANDIDATE_ID & "_geo.txt"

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
            xMin = col * pixelSize
            yMin = row * pixelSize
            DrawPixel pixelCount + 1, xMin, yMin, pixelSize
            pixelCount = pixelCount + 1
        End If
    Next j

    If pixelCount = 0 Then
        Err.Raise vbObjectError + 1, , "Input geometry contains no active pixels."
    End If

    MergePixels pixelCount
    ConfigureFrequencySamples
    DeleteResults
    FDSolver.Start

    ReportInformationToWindow "Candidate " & CANDIDATE_ID & " complete. Active pixels: " & CStr(pixelCount) & ". Run export_existing_vae_results.mcr after S-Parameters appear."
End Sub

Private Function ReadBinaryPixels(ByVal geometryPath As String) As Variant
    Dim fso As Object
    Dim fileHandle As Object
    Dim rawText As String
    Dim rawValues As Variant
    Dim values() As String
    Dim rawValue As Variant
    Dim valueCount As Long
    Dim pixelValue As String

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
    valueCount = 0
    For Each rawValue In rawValues
        pixelValue = Trim(CStr(rawValue))
        If Len(pixelValue) > 0 Then
            If pixelValue <> "0" And pixelValue <> "1" Then
                Err.Raise vbObjectError + 3, , "Invalid pixel value: " & pixelValue
            End If
            If valueCount >= GRID_SIZE * GRID_SIZE Then
                Err.Raise vbObjectError + 4, , "Expected 4096 pixels; found more than 4096"
            End If
            values(valueCount) = pixelValue
            valueCount = valueCount + 1
        End If
    Next rawValue

    If valueCount <> GRID_SIZE * GRID_SIZE Then
        Err.Raise vbObjectError + 5, , "Expected 4096 pixels; found " & CStr(valueCount)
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
        .Yrange -yMin, -(yMin + pixelSize)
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
        .AccuracyTet "1e-4"
        .AccuracySrf "1e-3"
        .MeshAdaptionTet "False"
        .SweepConsiderReset
        .SetNumberOfResultDataSamples "61"
        .AddSampleInterval "40", "100", "61", "Equidistant", "True"
        .AddInactiveSampleInterval "", "", "", "Automatic", "False"
    End With

    With IESolver
        .Reset
        .DeembedExternalPorts "True"
        .SetOpenBC_XY "True"
        .CalculateSParaforFieldsources "True"
    End With
End Sub

Private Sub EnsureFolderExists(ByVal folderPath As String)
    Dim fso As Object
    Dim parentPath As String

    Set fso = CreateObject("Scripting.FileSystemObject")
    If Not fso.FolderExists(folderPath) Then
        parentPath = fso.GetParentFolderName(folderPath)
        If Len(parentPath) > 0 And Not fso.FolderExists(parentPath) Then
            EnsureFolderExists parentPath
        End If
        fso.CreateFolder folderPath
    End If
End Sub
