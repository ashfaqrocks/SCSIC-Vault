$ErrorActionPreference = "Stop"
$vaultPath = "G:\SCSIC"
$logFile = "G:\SCSIC\Scripts\backup.log"

function Write-Log {
    param([string]$msg)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp - $msg" | Out-File -Append $logFile
}

try {
    Set-Location $vaultPath
    Write-Log "Starting vault backup"

    $status = git status --porcelain
    if (-not $status) {
        Write-Log "No changes to commit."
        exit 0
    }

    git add -A
    Write-Log "Staged changes."

    $date = Get-Date -Format "yyyy-MM-dd-HHmm"
    git commit -m "Automated daily backup $date"
    Write-Log "Committed."

    git push origin main
    Write-Log "Pushed to GitHub."

    Write-Log "Backup completed successfully."
} catch {
    Write-Log "ERROR: $_"
    exit 1
}