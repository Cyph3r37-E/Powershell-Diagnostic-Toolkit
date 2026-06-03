Import-Module .\Modules\Logging.psm1
Import-Module .\Modules\Diagnostics.psm1
Import-Module .\Modules\Cleanup.psm1
Import-Module .\Modules\Reporting.psm1
Import-Module .\Modules\Email.psm1
Import-Module .\Modules\Scheduler.psm1

// Menu for user interaction
function Show-Menu {

    Clear-Host

    Write-Host ""
    Write-Host "==================================="
    Write-Host " Enterprise Diagnostics Toolkit"
    Write-Host "==================================="

    Write-Host "1. Run Diagnostics"
    Write-Host "2. Cleanup System"
    Write-Host "3. Generate Report"
    Write-Host "4. Send Report"
    Write-Host "5. Create Scheduled Task"
    Write-Host "6. Exit"
}

do {

    Show-Menu

    $Choice =
        Read-Host "Select Option"

    switch ($Choice)
    {
        1 {
            $Data =
            Get-SystemDiagnostics

            $Data |
            Format-Table

            Write-Log "Diagnostics executed"
        }

        2 {
            Start-SystemCleanup

            Write-Log "Cleanup completed"
        }

        3 {
            $Data =
            Get-SystemDiagnostics

            Export-SystemReport $Data

            Write-Log "Report generated"
        }

        4 {
            Write-Host "Email functionality selected"
        }

        5 {
            Register-HealthCheckTask

            Write-Log "Scheduled task created"
        }

        6 {
            break
        }
    }

    Pause

} while ($true)