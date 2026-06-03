function Start-SystemCleanup {

    try {

        Remove-Item `
        "$env:TEMP\*" `
        -Recurse `
        -Force `
        -ErrorAction SilentlyContinue

        Remove-Item `
        "C:\Windows\Temp\*" `
        -Recurse `
        -Force `
        -ErrorAction SilentlyContinue

        Clear-RecycleBin `
        -Force `
        -ErrorAction SilentlyContinue

        return "Cleanup completed"

    }
    catch {

        return $_.Exception.Message
    }
}

Export-ModuleMember `
-Function Start-SystemCleanup