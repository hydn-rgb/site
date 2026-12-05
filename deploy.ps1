<#
  Deploy the portfolio to Cloudflare Pages with one command.
    .\deploy.ps1
    .\deploy.ps1 -Project other-project
  Requires: wrangler logged in on this machine, or CLOUDFLARE_API_TOKEN set.
#>
param(
  [string]$Project = "hydn-site",
  [string]$Dir = $PSScriptRoot
)

$ErrorActionPreference = "Stop"
$index = Join-Path $Dir "index.html"
if (-not (Test-Path $index)) { Write-Host "missing index.html: $index"; exit 2 }

if (-not $env:CLOUDFLARE_API_TOKEN) {
  Write-Host "[i] no CLOUDFLARE_API_TOKEN, checking wrangler login..."
  $who = (npx --yes wrangler@latest whoami 2>&1 | Out-String)
  if ($who -notmatch "Account ID") { Write-Host "[x] not logged in. run: npx wrangler login"; exit 2 }
}

Write-Host "[i] deploying $Dir -> $Project"
npx --yes wrangler@latest pages deploy $Dir --project-name $Project --branch main --commit-dirty=true
if ($LASTEXITCODE -ne 0) { Write-Host "[x] deploy failed exit=$LASTEXITCODE"; exit $LASTEXITCODE }
Write-Host "[ok] done"
