$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$distPath = Join-Path $root "dist"

if (Test-Path -LiteralPath $distPath) {
  Remove-Item -LiteralPath $distPath -Recurse -Force
}
New-Item -ItemType Directory -Path $distPath -Force | Out-Null

& (Join-Path $root "build-pages.ps1")
& (Join-Path $root "build-index.ps1")

Copy-Item -LiteralPath (Join-Path $root "styles.css") -Destination $distPath -Force
Copy-Item -LiteralPath (Join-Path $root "photos") -Destination $distPath -Recurse -Force
Copy-Item -LiteralPath (Join-Path $root "progjava") -Destination $distPath -Recurse -Force
[IO.File]::WriteAllText((Join-Path $distPath ".nojekyll"), "", [Text.UTF8Encoding]::new($false))

Write-Host "Site complet construit dans dist/."
