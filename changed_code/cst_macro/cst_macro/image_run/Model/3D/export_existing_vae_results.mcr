' CST VBA macro: export the S-parameter magnitudes from an already completed run.
' Run this macro only after import_single_vae_candidate.mcr has completed its solver run.

Option Explicit

Private Const OUTPUT_DIRECTORY As String = "D:\Xcheng\cst_results\design_01\"

Sub Main()
    On Error GoTo ExportFailure

    EnsureFolderExists OUTPUT_DIRECTORY
    ExportPowerSpectrum "Sxx", OUTPUT_DIRECTORY & "Sxx.txt"
    ExportPowerSpectrum "Sxy", OUTPUT_DIRECTORY & "Sxy.txt"
    ExportPowerSpectrum "Syx", OUTPUT_DIRECTORY & "Syx.txt"
    ExportPowerSpectrum "Syy", OUTPUT_DIRECTORY & "Syy.txt"

    MsgBox "Export complete:" & vbCrLf & OUTPUT_DIRECTORY, vbInformation, "VAE CST export"
    Exit Sub

ExportFailure:
    MsgBox "Export failed (" & CStr(Err.Number) & "): " & Err.Description, vbCritical, "VAE CST export"
End Sub

Private Sub ExportPowerSpectrum(ByVal dataType As String, ByVal outputPath As String)
    Dim resultFile As String
    Dim resultTreePath As String
    Dim resultData As Object
    Dim pointIndex As Long
    Dim pointCount As Long
    Dim realPart As Double
    Dim imaginaryPart As Double
    Dim fileNumber As Integer

    Select Case dataType
        Case "Sxx"
            resultTreePath = "1D Results\S-Parameters\SZmaxTE(0,0),ZmaxTE(0,0)"
        Case "Sxy"
            resultTreePath = "1D Results\S-Parameters\SZmaxTE(0,0),ZmaxTM(0,0)"
        Case "Syx"
            resultTreePath = "1D Results\S-Parameters\SZmaxTM(0,0),ZmaxTE(0,0)"
        Case "Syy"
            resultTreePath = "1D Results\S-Parameters\SZmaxTM(0,0),ZmaxTM(0,0)"
        Case Else
            Err.Raise vbObjectError + 1, , "Unsupported S-parameter: " & dataType
    End Select

    resultFile = Resulttree.GetFileFromTreeItem(resultTreePath)
    If Len(resultFile) = 0 Then
        Err.Raise vbObjectError + 2, , "Result tree item not found: " & resultTreePath
    End If

    Set resultData = Result1DComplex(resultFile)
    pointCount = resultData.GetN
    If pointCount = 0 Then
        Err.Raise vbObjectError + 3, , "Result contains no samples: " & resultTreePath
    End If

    fileNumber = FreeFile
    Open outputPath For Output As #fileNumber
    Print #fileNumber, "# frequency_THz,real,imaginary,power"
    For pointIndex = 0 To pointCount - 1
        realPart = resultData.GetYRe(pointIndex)
        imaginaryPart = resultData.GetYIm(pointIndex)
        Print #fileNumber, CStr(resultData.GetX(pointIndex)) & "," & CStr(realPart) & "," & CStr(imaginaryPart) & "," & CStr(realPart * realPart + imaginaryPart * imaginaryPart)
    Next pointIndex
    Close #fileNumber
    resultData.Clear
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
