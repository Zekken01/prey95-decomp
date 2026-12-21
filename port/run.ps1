# run.ps1 [-Arch x86|x64] [-Config RelWithDebInfo] [-Seconds 8] [-GameArgs 'DEMO4']
# Builds the port, copies it into build-port\run next to the game data from orig\,
# runs it for a few seconds and prints its stdout/stderr (crash reports go to stderr).
param( [ValidateSet('x86','x64')][string]$Arch = 'x86', [string]$Config = 'RelWithDebInfo', [int]$Seconds = 8, [string[]]$GameArgs = @() )
$root = Split-Path $PSScriptRoot -Parent
Set-Location $root
$bd = if ( $Arch -eq 'x64' ) { 'build-port\vs64' } else { 'build-port\vs' }
cmake --build $bd --config $Config 2>&1 | Select-String 'error|prey95.vcxproj ->'
$run = 'build-port\run'
New-Item -ItemType Directory -Force $run | Out-Null
Copy-Item orig\* $run -Force
Copy-Item "$bd\$Config\prey95.exe", "$bd\$Config\SDL2.dll" $run -Force
if ( Test-Path "$bd\$Config\prey95.pdb" ) { Copy-Item "$bd\$Config\prey95.pdb" $run -Force }
Push-Location $run
$a = @( $GameArgs | Where-Object { $_ } )
$p = if ( $a.Count ) { Start-Process .\prey95.exe -ArgumentList $a -PassThru -RedirectStandardOutput out.txt -RedirectStandardError err.txt }
     else { Start-Process .\prey95.exe -PassThru -RedirectStandardOutput out.txt -RedirectStandardError err.txt }
$p.WaitForExit( $Seconds * 1000 ) | Out-Null
if ( $p.HasExited ) { "exit code $($p.ExitCode)" } else { "still running after $Seconds s (pid $($p.Id))" }
'--- stdout'; Get-Content out.txt -Tail 25
'--- stderr'; Get-Content err.txt
Pop-Location
