# Prompt for project path
$projectPath = Read-Host "Enter full path to your project folder"

# Venv activation script path
$activateScript = Join-Path -Path $projectPath -ChildPath "venv\Scripts\Activate.ps1"

# Check if venv exists
if (!(Test-Path $activateScript)) {
    Write-Host "❌ Virtual environment not found at $activateScript" -ForegroundColor Red
    pause
    exit
}

# Launch new PowerShell window with venv activated
Start-Process powershell -ArgumentList "-NoExit", "-Command", "& '$activateScript'"
