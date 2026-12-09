$ErrorActionPreference = "Stop"

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw "winget is not available. Install or update App Installer from the Microsoft Store, then rerun this script."
}

$packages = @(
    "Docker.DockerDesktop",
    "Kubernetes.kubectl",
    "Kubernetes.kind",
    "Helm.Helm",
    "Git.Git",
    "Hashicorp.Terraform"
)

foreach ($package in $packages) {
    Write-Host "Installing $package..."
    & winget install --id $package --exact --accept-package-agreements --accept-source-agreements --disable-interactivity
    if ($LASTEXITCODE -ne 0) {
        throw "winget failed to install $package (exit code $LASTEXITCODE)."
    }
}

Write-Host ""
Write-Host "Prerequisite installation complete."
Write-Host "Start Docker Desktop and use Git Bash to run the workshop's .sh scripts."
Write-Host "Open a new Git Bash terminal, then run ./scripts/00-prereqs-check.sh to verify the workshop tools."
