param(
    [Parameter(Mandatory = $true)]
    [string]$CsvPath
)

$ErrorActionPreference = 'Stop'

function Send-Keys {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Keys,
        [int]$DelayMs = 800
    )

    $wshell.SendKeys($Keys)
    Start-Sleep -Milliseconds $DelayMs
}

if (-not (Test-Path -LiteralPath $CsvPath)) {
    throw "CSV file not found: $CsvPath"
}

$records = Import-Csv -LiteralPath $CsvPath
if (-not $records -or $records.Count -eq 0) {
    throw "CSV file does not contain any records: $CsvPath"
}

Add-Type -AssemblyName System.Windows.Forms
$wshell = New-Object -ComObject WScript.Shell

Write-Host "Opening Chrome on Facebook login page..."
Start-Process "chrome.exe" "https://www.facebook.com/login"
Start-Sleep -Seconds 4

[void][System.Console]::WriteLine()
Read-Host "Please log in to Facebook in Chrome, then press Enter here to continue"

# Try to focus Chrome before key automation.
for ($i = 0; $i -lt 5; $i++) {
    if ($wshell.AppActivate("Chrome")) { break }
    Start-Sleep -Milliseconds 500
}

if (-not $wshell.AppActivate("Chrome")) {
    throw "Could not bring Chrome window to foreground."
}

for ($index = 0; $index -lt $records.Count; $index++) {
    $row = $records[$index]

    if ($index -eq 0) {
        Write-Host "Navigating to Facebook Marketplace..."
        Send-Keys "^l"
        Send-Keys "https://www.facebook.com/marketplace{ENTER}" 2500
    }
    else {
        Write-Host "Opening new tab for listing $($index + 1)..."
        Send-Keys "^t"
        Send-Keys "https://www.facebook.com/marketplace{ENTER}" 2500
    }

    Write-Host "Creating listing $($index + 1) of $($records.Count)..."

    # Click "Create new listing" then "Item for sale"
    Send-Keys "{TAB}" 400
    Send-Keys "{TAB}" 400
    Send-Keys "{TAB}" 400
    Send-Keys "{ENTER}" 1800
    Send-Keys "{ENTER}" 1800

    # Title then tab to price
    Send-Keys ([string]$row.Title)
    Send-Keys "{TAB}" 600

    # Price then tab to category
    Send-Keys ([string]$row.Price)
    Send-Keys "{TAB}" 600

    # Category selection: Enter, Tab twice to Household, Enter
    Send-Keys "{ENTER}" 500
    Send-Keys "{TAB}" 350
    Send-Keys "{TAB}" 350
    Send-Keys "{ENTER}" 700

    # Condition selection: Tab, Enter, Down, Enter
    Send-Keys "{TAB}" 500
    Send-Keys "{ENTER}" 500
    Send-Keys "{DOWN}" 350
    Send-Keys "{ENTER}" 700

    # Description field after 3 tabs
    Send-Keys "{TAB}" 250
    Send-Keys "{TAB}" 250
    Send-Keys "{TAB}" 500
    Send-Keys ([string]$row.Description)

    # Location field after 5 tabs
    Send-Keys "{TAB}" 250
    Send-Keys "{TAB}" 250
    Send-Keys "{TAB}" 250
    Send-Keys "{TAB}" 250
    Send-Keys "{TAB}" 500
    Send-Keys ([string]$row.Location) 900

    Write-Host "Listing form $($index + 1) populated. Leaving tab open."
}

Write-Host ""
Write-Host "All records completed. All listing tabs remain open for manual image upload and publishing."
