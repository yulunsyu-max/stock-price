$ROOT = Get-Item .
$TOOLS = Join-Path $ROOT.FullName "stock-price\.tools"
$JAVA_HOME = Get-ChildItem -Path (Join-Path $TOOLS "jdk") -Directory | Select-Object -First 1
$MAVEN_HOME = Get-ChildItem -Path (Join-Path $TOOLS "maven") -Directory | Select-Object -First 1

if ($null -eq $JAVA_HOME -or $null -eq $MAVEN_HOME) {
    Write-Error "Java or Maven not found in .tools directory. Please ensure they are extracted correctly."
    exit 1
}

$env:JAVA_HOME = $JAVA_HOME.FullName
$env:M2_HOME = $MAVEN_HOME.FullName
$env:Path = "$($env:JAVA_HOME)\bin;$($env:M2_HOME)\bin;$env:Path"

Write-Host "Environment set up:"
Write-Host "JAVA_HOME: $env:JAVA_HOME"
Write-Host "MAVEN_HOME: $env:M2_HOME"

# Start Backend
Write-Host "Starting Backend..."
cd stock-price/backend
# Use Start-Process to run in background so we can also start frontend
Start-Process powershell -ArgumentList "-NoProfile", "-Command", "mvn spring-boot:run" -WindowStyle Normal

# Start Frontend
Write-Host "Starting Frontend..."
cd ../frontend
npm run dev
