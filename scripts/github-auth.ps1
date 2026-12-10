# Run this once in PowerShell to give the local toolchain write access to GitHub.
# Required scopes cover org repos + Actions workflows.

$ErrorActionPreference = "Stop"
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" +
  [System.Environment]::GetEnvironmentVariable("Path", "User")

gh auth login --hostname github.com --git-protocol https --web --scopes "repo,read:org,workflow"
gh auth status
gh api user --jq .login
gh api orgs/Meirk-Solutions-Inc --jq .login
