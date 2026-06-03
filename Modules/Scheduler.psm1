function Register-HealthCheckTask {

    $Action =
        New-ScheduledTaskAction `
        -Execute "PowerShell.exe" `
        -Argument "-File C:\Scripts\SystemDiagnostics.ps1"

    $Trigger =
        New-ScheduledTaskTrigger `
        -Daily `
        -At 8am

    Register-ScheduledTask `
    -TaskName "DailyHealthCheck" `
    -Action $Action `
    -Trigger $Trigger `
    -User "SYSTEM"
}

Export-ModuleMember `
-Function Register-HealthCheckTask