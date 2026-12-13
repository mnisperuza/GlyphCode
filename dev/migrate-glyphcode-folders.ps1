# Migrate VSCodium user data folders to GlyphCode folder names.
# Run this AFTER closing VSCodium / GlyphCode.

$ErrorActionPreference = "Stop"

$running = Get-Process -Name "VSCodium", "GlyphCode" -ErrorAction SilentlyContinue
if ($running) {
    Write-Error "Close all VSCodium / GlyphCode windows first, then run this script again."
    exit 1
}

$pairs = @(
    @{ From = (Join-Path $env:APPDATA "VSCodium");                  To = (Join-Path $env:APPDATA "GlyphCode") },
    @{ From = (Join-Path $env:USERPROFILE ".vscode-oss");           To = (Join-Path $env:USERPROFILE ".glyphcode-oss") }
)

foreach ($pair in $pairs) {
    if (-not (Test-Path -LiteralPath $pair.From)) {
        Write-Host "Skip (not found): $($pair.From)"
        continue
    }

    if (Test-Path -LiteralPath $pair.To) {
        Write-Host "Skip (already exists): $($pair.To)"
        continue
    }

    Move-Item -LiteralPath $pair.From -Destination $pair.To
    Write-Host "Renamed: $($pair.From) -> $($pair.To)"
}

Write-Host ""
Write-Host "Done. Install the GlyphCode build so it uses these folders."
