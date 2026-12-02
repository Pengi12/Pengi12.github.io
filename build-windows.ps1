# Run from the project folder after installing libvips and adding vips to PATH.
$ErrorActionPreference = "Stop"
if (-not (Get-Command vips -ErrorAction SilentlyContinue)) {
  throw "libvips is not on PATH. Install libvips and add its bin folder to PATH."
}
if (-not (Test-Path ".\map.jpg")) {
  throw "map.jpg not found. Put your image in this folder and name it map.jpg."
}
if (Test-Path ".\tiles") { Remove-Item ".\tiles" -Recurse -Force }
New-Item -ItemType Directory -Path ".\tiles" | Out-Null
# JPEG is broadly supported by OpenSeadragon's DZI tile source.
vips dzsave ".\map.jpg" ".\tiles\map" --layout dz --tile-size 256 --overlap 1 --suffix ".jpg[Q=88]"
Write-Host "Done. Created tiles\map.dzi and tiles\map_files\"
