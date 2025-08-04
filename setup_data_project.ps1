# Prompt for project folder
$projectPath = Read-Host "Enter full path to your project folder"

# Define paths
$venvPath = Join-Path $projectPath "venv"
$activateScript = Join-Path $venvPath "Scripts\Activate.ps1"
$pipPath = Join-Path $venvPath "Scripts\pip.exe"
$pythonPath = Join-Path $venvPath "Scripts\python.exe"
$jupyterPath = Join-Path $venvPath "Scripts\jupyter.exe"
$requirementsPath = Join-Path $projectPath "requirements.txt"

# Check if venv exists
if (!(Test-Path $activateScript)) {
    Write-Host "❌ Virtual environment not found at $venvPath" -ForegroundColor Red
    pause
    exit
}

# Activate venv and run setup commands
Start-Process powershell -ArgumentList @(
    "-NoLogo",
    "-NoExit",
    "-Command",
    "& {
        & '$activateScript';
        Set-Location -Path '$projectPath';
        Write-Host 'Upgrading pip...' -ForegroundColor Cyan;
        & '$pythonPath' -m pip install --upgrade pip;

        Write-Host 'Installing packages: pandas, jupyter, matplotlib, seaborn, openpyxl, SQLAlchemy...' -ForegroundColor Cyan;
& '$pipPath' install pandas jupyter matplotlib seaborn openpyxl SQLAlchemy;


        Write-Host 'Launching Jupyter Notebook...' -ForegroundColor Cyan;
        & '$jupyterPath';

        Write-Host 'Freezing requirements.txt...' -ForegroundColor Cyan;
        & '$pipPath' freeze > '$requirementsPath';

        Write-Host 'Installed packages:' -ForegroundColor Cyan;
& '$pipPath' list;

        Write-Host 'Done! Environment ready.' -ForegroundColor Green;
    }"
)

