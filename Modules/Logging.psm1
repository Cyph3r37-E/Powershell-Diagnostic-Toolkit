$Global:LogFile = ".\Logs\SystemLog.txt"

function Write-Log {

    param([string]$Message)

    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    Add-Content `
        -Path $Global:LogFile `
        -Value "$Timestamp - $Message"
}

Export-ModuleMember -Function Write-Log