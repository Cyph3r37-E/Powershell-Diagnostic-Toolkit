function Export-SystemReport {

    param(
        [object]$Data
    )

    $Date =
        Get-Date -Format "yyyy-MM-dd_HHmmss"

    $TxtReport =
        ".\Reports\TXT\Report_$Date.txt"

    $HtmlReport =
        ".\Reports\HTML\Report_$Date.html"

    $Data |
    Out-File $TxtReport

    $Data |
    ConvertTo-Html `
    -Title "System Health Report" `
    -PreContent "<h1>System Diagnostics Report</h1>" |
    Out-File $HtmlReport

    return $HtmlReport
}

Export-ModuleMember `
-Function Export-SystemReport