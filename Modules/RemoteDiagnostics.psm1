function Get-RemoteDiagnostics {

    $Computers = Get-Content ".\Computers.txt"

    foreach ($Computer in $Computers)
    {
        Write-Host "Checking $Computer"

        try
        {
            Get-CimInstance `
                Win32_OperatingSystem `
                -ComputerName $Computer

        }
        catch
        {
            Write-Host "Could not connect to $Computer"
        }
    }
}

Export-ModuleMember -Function Get-RemoteDiagnostics