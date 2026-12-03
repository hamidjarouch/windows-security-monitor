# Windows Security Monitor v1.0

$threshold = 5
$interval = 10
$window = 5
$logFile = "$HOME\security_monitor_alerts.log"
$wasAlert = $false

Write-Host "Security Monitor Started" -ForegroundColor Cyan

while ($true) {

    $time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    try {
        $count = @(Get-WinEvent -FilterHashtable @{
            LogName = 'Security'
            ID = 4625
            StartTime = (Get-Date).AddMinutes(-$window)
        } -ErrorAction Stop).Count
    }
    catch {
        if ($_.FullyQualifiedErrorId -like 'NoMatchingEventsFound*') {
            $count = 0
        }
        else {
            Write-Host "$time ERROR: Cannot read logs" -ForegroundColor Yellow
            Start-Sleep -Seconds $interval
            continue
        }
    }

    if ($count -ge $threshold) {
        $message = "$time ALERT: $count failed logins"
        Write-Host $message -ForegroundColor Red

        if (-not $wasAlert) {
            try {
                Add-Content -Path $logFile -Value $message -ErrorAction Stop
                $wasAlert = $true
            }
            catch {
                Write-Host "ERROR: Cannot save alert" -ForegroundColor Yellow
            }
        }
    }
    else {
        Write-Host "$time NORMAL: $count failed logins" -ForegroundColor Green
        $wasAlert = $false
    }

    Start-Sleep -Seconds $interval
}