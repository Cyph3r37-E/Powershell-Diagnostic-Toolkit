function Get-SystemDiagnostics {

    $OS = Get-CimInstance Win32_OperatingSystem

    $CPU = Get-CimInstance Win32_Processor

    $RAM = Get-CimInstance Win32_ComputerSystem

    $Disk = Get-PSDrive -PSProvider FileSystem

    $Network = Get-NetIPAddress `
    -AddressFamily IPv4 `
    -ErrorAction SilentlyContinue

    [PSCustomObject]@{

        ComputerName = $env:COMPUTERNAME

        OS = $OS.Caption

        Version = $OS.Version

        CPU = $CPU.Name

        RAMGB = [math]::Round(
            $RAM.TotalPhysicalMemory / 1GB,2)

        FreeDiskGB = [math]::Round(
            ($Disk.Free | Measure-Object -Sum).Sum / 1GB,2)

        IPAddress = (
            $Network |
            Select-Object -First 1
        ).IPAddress
    }
}

Export-ModuleMember -Function Get-SystemDiagnostics