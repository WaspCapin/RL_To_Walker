# RuneLite to Walker V2 Coordinate Converter

function Convert-RuneliteToWalker {
    param(
        [int]$X,
        [int]$Y
    )
    
    $WalkerX = ($X * 4) - 4096
    $WalkerY = 50430 - ($Y * 4)
    
    return @{
        X = $WalkerX
        Y = $WalkerY
    }
}

# Initialize conversion log
$conversionLog = @()

# Main loop
while ($true) {
    Clear-Host
    
    Write-Host "==================================" -ForegroundColor Cyan
    Write-Host "---RuneLite to Walker Converter---" -ForegroundColor Cyan
    Write-Host "==================================" -ForegroundColor Cyan
    Write-Host ""
    
    # Display conversion history
    if ($conversionLog.Count -gt 0) {
        Write-Host "--- Conversion History ---" -ForegroundColor Magenta
        foreach ($entry in $conversionLog) {
            Write-Host "RL($($entry.RLX), $($entry.RLY)) - Walker[$($entry.WalkerX), $($entry.WalkerY)]" -ForegroundColor Gray
        }
        Write-Host ""
    }
    
    # Get RuneLite X coordinate
    $RLX = Read-Host "Enter RuneLite X (or 'q' to quit)"
    
    # Check for quit
    if ($RLX -eq 'q' -or $RLX -eq 'Q') {
        Write-Host ""
        Write-Host "Exiting converter. Goodbye!" -ForegroundColor Yellow
        break
    }
    
    # Get RuneLite Y coordinate
    $RLY = Read-Host "Enter RuneLite Y"
    
    # Convert to integers
    try {
        $RLX = [int]$RLX
        $RLY = [int]$RLY
    }
    catch {
        Write-Host ""
        Write-Host "Invalid input! Please enter numeric values." -ForegroundColor Red
        Start-Sleep -Seconds 2
        continue
    }
    
    # Perform conversion
    $Walker = Convert-RuneliteToWalker -X $RLX -Y $RLY
    
    # Add to log
    $conversionLog += @{
        RLX = $RLX
        RLY = $RLY
        WalkerX = $Walker.X
        WalkerY = $Walker.Y
    }
    
    # Display result
    Write-Host ""
    Write-Host "Walker V2 Coordinates: " -NoNewline -ForegroundColor Green
    Write-Host "[$($Walker.X), $($Walker.Y)]" -ForegroundColor Yellow
    Write-Host ""
    
    # Pause before continuing
    Write-Host "Press Enter to convert another..." -ForegroundColor Cyan
    Read-Host
}
