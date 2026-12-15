# Try wcc386 flag combinations on one file and rank by differing bytes.
# usage: tools\sweep.ps1 src\prey\vector3.c
param([Parameter(Mandatory)][string]$Src)
$root = Split-Path $PSScriptRoot -Parent
$name = [IO.Path]::GetFileNameWithoutExtension($Src)
$cpu = '-3r', '-4r', '-5r'
$fp = '-fp3', '-fp5'
$opt = '-oxt', '-oxte', '-oneatx', '-oaxet', '-oxte -oe=40', '-oneatxe', '-otexanr', '-oxter', '-ontexar', '-oaxetr', '-oxtei', '-oxtel+e'
$res = foreach ($c in $cpu) { foreach ($f in $fp) { foreach ($o in $opt) {
    $flags = "-d1 $c $f $o -s"
    & (Join-Path $PSScriptRoot 'wcc.ps1') $Src $flags 2>$null | Out-Null
    $out = python -I (Join-Path $PSScriptRoot 'compare.py') (Join-Path $root "build\obj\$name.obj") 2>&1
    $ok = ($out | Select-String '  OK$').Count
    $bad = if ($out[-1] -match '\((\d+) bytes') { [int]$Matches[1] } elseif ($out[-1] -eq 'MATCH') { 0 } else { 99999 }
    [pscustomobject]@{ Bad = $bad; OkFuncs = $ok; Flags = $flags }
}}}
$res | Sort-Object Bad | Select-Object -First 15 | Format-Table -AutoSize
