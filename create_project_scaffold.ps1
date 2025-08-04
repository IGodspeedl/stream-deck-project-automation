# Prompt user for project name
$projectName = Read-Host "Enter project name"

# Define project root directory
$basePath = "$HOME\Projects"
$projectPath = Join-Path -Path $basePath -ChildPath $projectName

# Check if project folder already exists
if (Test-Path $projectPath) {
    Write-Host "❌ Project '$projectName' already exists at $projectPath" -ForegroundColor Red
    pause
    exit
}

# Define subfolders (including raw and cleaned)
$folders = @(
    "$projectPath\data\raw",
    "$projectPath\data\cleaned",
    "$projectPath\notebooks",
    "$projectPath\scripts",
    "$projectPath\outputs"
)

# Create all folders
foreach ($folder in $folders) {
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
}

# Optional: Create a README placeholder
New-Item -ItemType File -Path "$projectPath\README.md" -Force | Out-Null

# Optional: Open project folder in File Explorer
Start-Process explorer "$projectPath"

# Optional: Automatically open in VS Code
# Start-Process "C:\Users\gregr\AppData\Local\Programs\Microsoft VS Code\Code.exe" "$projectPath"

Write-Host "✅ Project '$projectName' created at $projectPath" -ForegroundColor Green
pause
