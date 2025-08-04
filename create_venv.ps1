# Prompt for project path
$projectPath = Read-Host "Enter full path to your project folder"

# Validate folder
if (!(Test-Path $projectPath)) {
    Write-Host "❌ Project path not found." -ForegroundColor Red
    pause
    exit
}

# Define venv path
$venvPath = Join-Path -Path $projectPath -ChildPath "venv"

# Check if venv already exists
if (Test-Path $venvPath) {
    Write-Host "⚠️ Virtual environment already exists at $venvPath" -ForegroundColor Yellow
    pause
    exit
}

# Create venv
python -m venv "$venvPath"

# Confirm success
if (Test-Path "$venvPath\Scripts\Activate.ps1") {
    Write-Host "✅ Virtual environment created at $venvPath" -ForegroundColor Green
} else {
    Write-Host "❌ Something went wrong creating the venv." -ForegroundColor Red
}

pause
