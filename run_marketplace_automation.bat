@echo off
setlocal

set "SCRIPT_DIR=%~dp0"
set "PS1_SCRIPT=%SCRIPT_DIR%marketplace_automation.ps1"
set "CSV_FILE=%SCRIPT_DIR%listings.csv"

if not exist "%PS1_SCRIPT%" (
  echo ERROR: Could not find PowerShell script: %PS1_SCRIPT%
  exit /b 1
)

if not exist "%CSV_FILE%" (
  echo ERROR: Could not find CSV file: %CSV_FILE%
  echo Please create listings.csv next to this .bat file with headers: Title,Price,Description,Location
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1_SCRIPT%" -CsvPath "%CSV_FILE%"
set "EXIT_CODE=%ERRORLEVEL%"

if not "%EXIT_CODE%"=="0" (
  echo.
  echo Automation finished with errors. Exit code: %EXIT_CODE%
) else (
  echo.
  echo Automation complete.
)

exit /b %EXIT_CODE%
