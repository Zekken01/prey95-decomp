# Compile one source file with Watcom C 10.0a.
# usage: tools\wcc.ps1 src\prey\vector3.c ["-d1 -5r ..."]
# Writes build\obj\<name>.obj (or $env:PREY_OBJDIR). Flags default to $env:PREY_CFLAGS or the project default.
param([Parameter(Mandatory)][string]$Src, [string]$Flags)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
# Watcom 10.0a mangles argv paths with spaces, so use 8.3 names everywhere.
function Get-Short([string]$p) { (New-Object -ComObject Scripting.FileSystemObject).GetFolder($p).ShortPath }
# $env:PREY_WATCOM picks another toolchain dir under ..\toolchains (e.g. watcom10beta)
$tc = if ($env:PREY_WATCOM) { $env:PREY_WATCOM } else { 'watcom10a' }
$w = Join-Path (Get-Short (Join-Path $root "..\toolchains\$tc")) 'WATCOM'
$env:WATCOM = $w
$env:INCLUDE = "$w\H$(if ($env:PREY_INCLUDE) { ';' + $env:PREY_INCLUDE })"
$env:PATH = "$w\BINNT;$env:PATH"
$default = '-d1 -5r -fp5 -fpi87 -oneatx -s'
# the MACT library was built separately with -fp3 (tokenlib only matches with it)
if ($Src -match 'libmact') { $default = '-d1 -5r -fp3 -fpi87 -oneatx -s' }
$srcPath = Resolve-Path (Join-Path $root $Src) -ErrorAction SilentlyContinue
if (-not $srcPath) { $srcPath = Resolve-Path $Src }
# per-module override: src\prey\foo.flags next to foo.c (one line of wcc386 flags)
$flagFile = [IO.Path]::ChangeExtension($srcPath, '.flags')
if (-not $Flags -and (Test-Path $flagFile)) { $Flags = (Get-Content $flagFile -Raw).Trim() }
if (-not $Flags) { $Flags = $(if ($env:PREY_CFLAGS) { $env:PREY_CFLAGS } else { $default }) }
$Flags = $Flags -split ' +'
$srcFull = Resolve-Path (Join-Path $root $Src) -ErrorAction SilentlyContinue
if (-not $srcFull) { $srcFull = Resolve-Path $Src }
$srcDir = Get-Short (Split-Path $srcFull)
$objDir = if ($env:PREY_OBJDIR) { $env:PREY_OBJDIR } else { Join-Path $root 'build\obj' }
New-Item -ItemType Directory -Force $objDir | Out-Null
$objDir = Get-Short $objDir
$name = [IO.Path]::GetFileNameWithoutExtension($srcFull)
Push-Location $srcDir
try {
    $cmd = "$w\BINNT\WCC386.EXE -zq $($Flags -join ' ') -fo=$objDir\$name.obj $name.c"
    if ($env:PREY_VERBOSE) { Write-Host $cmd }
    cmd /c $cmd
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
} finally { Pop-Location }
