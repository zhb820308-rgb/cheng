' Export the four CST TE/TM S-parameter results from the active completed run.
Option Explicit

Private Const CANDIDATE_BATCH As String = "batch_03"
Private Const CANDIDATE_ID As String = "05"


Private Const OUTPUT_DIRECTORY As String = "D:\Xcheng\cst_results\inverse_100_" & CANDIDATE_BATCH & "_design_" & CANDIDATE_ID & "\"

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
    Dim resultTreePath As String
    Dim resultFile As String
    Dim resultData As Object
    Dim fileNumber As Integer
    Dim pointIndex As Long
    Dim pointCount As Long
    Dim realPart As Double
    Dim imaginaryPart As Double

    Select Case dataType
        Case "Sxx": resultTreePath = "1D Results\S-Parameters\SZmax(1),Zmax(1)"
        Case "Sxy": resultTreePath = "1D Results\S-Parameters\SZmax(1),Zmax(2)"
        Case "Syx": resultTreePath = "1D Results\S-Parameters\SZmax(2),Zmax(1)"
        Case "Syy": resultTreePath = "1D Results\S-Parameters\SZmax(2),Zmax(2)"
        Case Else: Err.Raise vbObjectError + 1, , "Unsupported S-parameter: " & dataType
    End Select

    resultFile = Resulttree.GetFileFromTreeItem(resultTreePath)
    If Len(resultFile) = 0 Then Err.Raise vbObjectError + 2, , "Result tree item not found: " & resultTreePath
    Set resultData = Result1DComplex(resultFile)
    pointCount = resultData.GetN
    If pointCount = 0 Then Err.Raise vbObjectError + 3, , "Result contains no samples: " & resultTreePath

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
        If Len(parentPath) > 0 And Not fso.FolderExists(parentPath) Then EnsureFolderExists parentPath
        fso.CreateFolder folderPath
    End If
End Sub
