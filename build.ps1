param([Parameter(Mandatory=$true)][string]$Game)
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
if (-not (Test-Path "$root\games\$Game\project.godot")) { throw "No Godot project at games\$Game" }
New-Item -ItemType Directory -Force "$root\build\$Game\windows" | Out-Null
docker run --rm -v "${root}:/work" ogf-godot-builder --path "games/$Game" --export-release "Windows Desktop" "/work/build/$Game/windows/$Game.exe"
if ($LASTEXITCODE -ne 0) { throw "Build failed" }
Write-Host "Built: $root\build\$Game\windows\$Game.exe" -ForegroundColor Green
