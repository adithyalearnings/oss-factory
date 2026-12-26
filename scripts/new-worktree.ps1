param(
  [Parameter(Mandatory = $true)][string]$Slug,
  [Parameter(Mandatory = $true)][string]$Issue,
  [Parameter(Mandatory = $true)][string]$Name
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$RepoDir = Join-Path $Root "workspaces\$Slug"
$Branch = "fix/$Issue-$Name"
$WtDir = Join-Path $Root "workspaces\$Slug-wt-$Issue"

if (-not (Test-Path (Join-Path $RepoDir ".git"))) {
  Write-Error "Repo not found at $RepoDir"
  exit 1
}
if (Test-Path $WtDir) {
  Write-Error "Worktree already exists: $WtDir"
  exit 1
}

git -C $RepoDir fetch --all --prune
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$defaultBranch = "main"
$originHead = git -C $RepoDir symbolic-ref refs/remotes/origin/HEAD 2>$null
if ($originHead) { $defaultBranch = ($originHead -replace "^refs/remotes/origin/", "").Trim() }

$baseRef = "origin/$defaultBranch"
git -C $RepoDir rev-parse --verify "upstream/$defaultBranch" 2>$null | Out-Null
if ($LASTEXITCODE -eq 0) { $baseRef = "upstream/$defaultBranch" }

git -C $RepoDir worktree add -b $Branch $WtDir $baseRef
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Host "Worktree ready: $WtDir (branch: $Branch from $baseRef)"
