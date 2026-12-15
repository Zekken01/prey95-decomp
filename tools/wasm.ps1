# Assemble one .asm with Watcom 10.0a WASM -> build\obj\<name>.obj
# usage: tools\wasm.ps1 src\asm\raster.asm
param([Parameter(Mandatory)][string]$Src)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
function Get-Short([string]$p) { (New-Object -ComObject Scripting.FileSystemObject).GetFolder($p).ShortPath }
$w = Join-Path (Get-Short (Join-Path $root '..\toolchains\watcom10a')) 'WATCOM'
$srcPath = Resolve-Path (Join-Path $root $Src) -ErrorAction SilentlyContinue
if (-not $srcPath) { $srcPath = Resolve-Path $Src }
$objDir = Join-Path $root 'build\obj'
New-Item -ItemType Directory -Force $objDir | Out-Null
$objDir = Get-Short $objDir
$name = [IO.Path]::GetFileNameWithoutExtension($srcPath)
Push-Location (Get-Short (Split-Path $srcPath))
try {
    cmd /c "$w\BINNT\WASM.EXE -q -fo=$objDir\$name.obj $name.asm"
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
} finally { Pop-Location }
