#!/usr/bin/env pwsh

# Function to check command availability
function Test-Command {
    param ($Command)
    if (Get-Command $Command -ErrorAction SilentlyContinue) {
        return $true
    }
    return $false
}

Write-Host "Starting Class Comparer Application with Dynamic Ports..." -ForegroundColor Green

# Check prerequisites
if (-not (Test-Command "mvn")) {
    Write-Host "Error: Maven ('mvn') not found in PATH." -ForegroundColor Red
    exit 1
}
if (-not (Test-Command "java")) {
    Write-Host "Error: Java ('java') not found in PATH." -ForegroundColor Red
    exit 1
}
if (-not (Test-Command "npx")) {
    Write-Host "Error: Node.js ('npx') not found in PATH." -ForegroundColor Red
    exit 1
}

function Get-FreePort {
    param (
        [int]$StartPort
    )
    $port = $StartPort
    while ($true) {
        $tcpConnection = Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue
        if ($null -eq $tcpConnection) {
            return $port
        }
        $port++
    }
}

# Find free ports
$backendPort = Get-FreePort -StartPort 8080
$frontendPort = Get-FreePort -StartPort 3000

Write-Host "Selected Backend Port: $backendPort" -ForegroundColor Cyan
Write-Host "Selected Frontend Port: $frontendPort" -ForegroundColor Cyan

# Update frontend config
$configPath = "$(Get-Location)\class-comparer\frontend\config.js"
$configContent = "window.API_BASE_URL = 'http://localhost:$backendPort/api';"
Set-Content -Path $configPath -Value $configContent
Write-Host "Updated frontend config at $configPath"

# Navigate to backend and start it
Write-Host "Starting Backend..." -ForegroundColor Cyan
$backendPath = "$(Get-Location)\class-comparer\backend"
Push-Location $backendPath

Write-Host "Cleaning and compiling backend..."
cmd /c mvn clean compile

if ($LASTEXITCODE -ne 0) {
    Write-Host "Build failed!" -ForegroundColor Red
    Pop-Location
    exit 1
}

Write-Host "Copying dependencies..."
cmd /c mvn org.apache.maven.plugins:maven-dependency-plugin:3.6.1:copy-dependencies -DoutputDirectory=target/lib

if ($LASTEXITCODE -ne 0) {
    Write-Host "Dependency copy failed!" -ForegroundColor Red
    Pop-Location
    exit 1
}

Write-Host "Starting backend server on port $backendPort..." -ForegroundColor Green
Start-Process -FilePath "java" -ArgumentList "-Dserver.port=$backendPort", "-cp", "`"target\classes;target\lib\*`"", "com.example.classcompare.ClassCompareApp" -NoNewWindow
Pop-Location

# Navigate to frontend and start it
$frontendPath = "$(Get-Location)\class-comparer\frontend"
Push-Location $frontendPath

Write-Host "Starting Frontend on port $frontendPort..." -ForegroundColor Green
Write-Host "Application will be available at: http://localhost:$frontendPort" -ForegroundColor Green

# Start http-server using npx
Start-Process -FilePath "npx.cmd" -ArgumentList "http-server", "-p", "$frontendPort", "-c-1", "--cors", "--silent" -NoNewWindow
Pop-Location
