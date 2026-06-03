function Send-SystemReport {

    param(
        [string]$Attachment,
        [string]$Recipient
    )

    Send-MailMessage `
    -From "reports@example.com" `
    -To $Recipient `
    -Subject "System Health Report" `
    -Body "Attached report." `
    -Attachments $Attachment `
    -SmtpServer "smtp.office365.com" `
    -Port 587 `
    -UseSsl
}

Export-ModuleMember `
-Function Send-SystemReport