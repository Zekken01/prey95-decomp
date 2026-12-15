# Disassemble an .obj with Watcom 10.0a WDISASM (code lines only).
# usage: tools\dis.ps1 build\obj\vector3.obj
param([Parameter(Mandatory)][string]$Obj)
$root = Split-Path $PSScriptRoot -Parent
function Get-ShortFile([string]$p) { (New-Object -ComObject Scripting.FileSystemObject).GetFile((Resolve-Path $p)).ShortPath }
function Get-Short([string]$p) { (New-Object -ComObject Scripting.FileSystemObject).GetFolder($p).ShortPath }
$w = Join-Path (Get-Short (Join-Path $root '..\toolchains\watcom10a')) 'WATCOM'
cmd /c "$w\BINNT\WDISASM.EXE $(Get-ShortFile $Obj)"
