Write-Host "Starting Class XII Mathematics Hub..." -ForegroundColor Cyan
Write-Host "Opening in browser..." -ForegroundColor Green

# Start the python HTTP server in the background
$serverJob = Start-Job -ScriptBlock {
    python -m http.server 8000
}

# Wait a second for it to spin up
Start-Sleep -Seconds 1

# Open default browser
Start-Process "http://localhost:8000"

Write-Host "Server running at http://localhost:8000"
Write-Host "Press any key to stop the server and exit..."
$Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown") | Out-Null

# Cleanup
Stop-Job $serverJob
Remove-Job $serverJob
Write-Host "Server stopped."
