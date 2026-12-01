# Build the cycle game through the engine's shared Windows build. Does not launch the game.
param([string]$Rom=(Join-Path (Split-Path -Parent $PSScriptRoot) 'monsterparty.nes'), [string]$BuildDir='build',
      [string]$EngineRoot, [string]$RecompUi, [string[]]$CMakeArgs=@())
$ErrorActionPreference='Stop'
$root=Split-Path -Parent $PSScriptRoot
if (-not $EngineRoot) { $EngineRoot=Join-Path $root 'nesrecomp' }
& (Join-Path $EngineRoot 'tools/build_cycle_windows.ps1') -ProjectRoot $root -Rom $Rom -BuildDir $BuildDir -EngineRoot $EngineRoot -RecompUi $RecompUi -CMakeArgs $CMakeArgs
