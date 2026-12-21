# shot.ps1 -Frame 400 [-Keys 'W','W'] [-KeyDelay 3] [-GameArgs DEMO4] [-Out shot.png]
# Runs the built port (build-port\run), posts key presses to its window after
# KeyDelay seconds, dumps frame N via PREY_SHOT and saves a 3x PNG of it.
param( [int]$Frame = 400, [string[]]$Keys = @(), [double]$KeyDelay = 3, [string[]]$GameArgs = @( 'DEMO4' ),
       [string]$Out = 'shot.png', [int]$Timeout = 40 )
Add-Type -AssemblyName System.Drawing
Add-Type @'
using System; using System.Runtime.InteropServices;
public static class PW {
  [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr h, uint m, IntPtr w, IntPtr l);
  [DllImport("user32.dll")] public static extern uint MapVirtualKey(uint c, uint t);
}
'@
$run = Join-Path ( Split-Path $PSScriptRoot -Parent ) 'build-port\run'
Push-Location $run
Remove-Item shot.bmp -ErrorAction SilentlyContinue
$env:PREY_SHOT = "$Frame"; $env:PREY_SHOT_EXIT = '1'
$p = Start-Process .\prey95.exe -ArgumentList $GameArgs -PassThru -RedirectStandardOutput out.txt -RedirectStandardError err.txt
Remove-Item env:PREY_SHOT, env:PREY_SHOT_EXIT
if ( $Keys.Count ) {
  Start-Sleep -Milliseconds ( $KeyDelay * 1000 )
  $p.Refresh(); $h = $p.MainWindowHandle
  foreach ( $k in $Keys ) {
    $vk = [uint32][char]$k.ToUpper()[0]
    if ( $k.Length -gt 1 ) { $vk = @{ UP = 0x26; DOWN = 0x28; LEFT = 0x25; RIGHT = 0x27; SPACE = 0x20; ENTER = 0x0d; ESC = 0x1b; TAB = 0x09 }[ $k.ToUpper() ] }
    $sc = [PW]::MapVirtualKey( $vk, 0 )
    [PW]::PostMessage( $h, 0x100, [IntPtr]$vk, [IntPtr]( 1 -bor ( $sc -shl 16 ) ) ) | Out-Null
    Start-Sleep -Milliseconds 150
    [PW]::PostMessage( $h, 0x101, [IntPtr]$vk, [IntPtr]( 1 -bor ( $sc -shl 16 ) -bor 0xC0000000 ) ) | Out-Null
    Start-Sleep -Milliseconds 250
  }
}
$p.WaitForExit( $Timeout * 1000 ) | Out-Null
if ( -not $p.HasExited ) { Stop-Process -Id $p.Id; 'timed out' }
Get-Content out.txt | Select-String -NotMatch 'goddamnit' | Select -Last 4
Get-Content err.txt
if ( Test-Path shot.bmp ) {
  $b = [Drawing.Bitmap]::FromFile( "$run\shot.bmp" )
  $big = New-Object Drawing.Bitmap 960, 600
  $g = [Drawing.Graphics]::FromImage( $big ); $g.InterpolationMode = 'NearestNeighbor'
  $g.DrawImage( $b, 0, 0, 960, 600 ); $big.Save( "$run\$Out" ); $b.Dispose()
  "saved $run\$Out"
}
Pop-Location
