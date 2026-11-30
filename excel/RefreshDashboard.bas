Attribute VB_Name = "Module1"
Sub RefreshDashboard()
    ThisWorkbook.RefreshAll

    With ThisWorkbook.Worksheets("Dashboard")
        .Range("B13").Value = "Last refreshed:"
        .Range("C13").Value = Now
        .Range("C13").NumberFormat = "dd.mm.yyyy hh:mm"
    End With

    MsgBox "Dashboard refreshed.", vbInformation
End Sub


