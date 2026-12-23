
$ErrorActionPreference = "Stop"

function Run-Docker {
    param([string[]]$Arguments)

    & docker @Arguments

    if ($LASTEXITCODE -ne 0) {
        throw "Docker command failed. Deployment stopped."
    }
}

Write-Host "`n===== CI: CONTINUOUS INTEGRATION =====" -ForegroundColor Cyan

Write-Host "1. Checking project files..."
if (!(Test-Path "index.html") -or !(Test-Path "Dockerfile")) {
    throw "Required project files are missing."
}
Write-Host "Project files OK"

Write-Host "2. Running tests..."
$content = Get-Content "index.html" -Raw

if ($content -notmatch "My first CI/CD deployment") {
    throw "Test failed: expected text not found."
}

Write-Host "Tests passed!" -ForegroundColor Green

Write-Host "3. Building Docker image..."
Run-Docker @("build", "-t", "my-website:v1", ".")

Write-Host "`n===== CD: CONTINUOUS DEPLOYMENT =====" -ForegroundColor Cyan

Write-Host "4. Replacing the running application..."
& docker rm -f my-website 2>$null
Run-Docker @("run", "-d", "--name", "my-website", "-p", "8080:80", "my-website:v1")

Write-Host "`nDeployment completed!" -ForegroundColor Green
Write-Host "Visit http://localhost:8080"
