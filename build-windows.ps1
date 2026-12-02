$ErrorActionPreference = "Stop"

if (-not (Get-Command vips -ErrorAction SilentlyContinue)) {
    throw "libvips is not on PATH."
}

if (-not (Test-Path ".\map.png")) {
    throw "map.png not found."
}

if (Test-Path ".\tiles") {
    Remove-Item ".\tiles" -Recurse -Force
}

New-Item -ItemType Directory -Path ".\tiles" | Out-Null

vips dzsave ".\map.png" ".\tiles\map" --layout dz --tile-size 512 --overlap 1 --suffix ".png"

Write-Host "Done. Created PNG tiles."