# Package the Windows release through the engine's packager, without ROMs or player data.
#   powershell -File tools\make_release.ps1 [-Rom monsterparty.nes] [-SkipBuild] [-BuildDir build-release]
param([string]$Rom=(Join-Path (Split-Path -Parent $PSScriptRoot) 'monsterparty.nes'), [string]$BuildDir='build-release',
      [string]$ReleaseVersion='0.1.2', [string]$EngineRoot, [string]$RecompUi, [switch]$SkipBuild)
$ErrorActionPreference='Stop'
$root=Split-Path -Parent $PSScriptRoot
if (-not $EngineRoot) { $EngineRoot=Join-Path $root 'nesrecomp' }
$build=[IO.Path]::GetFullPath($(if ([IO.Path]::IsPathRooted($BuildDir)) { $BuildDir } else { Join-Path $root $BuildDir }))
# The release is the launcher build of this version without the developer mod probes.
$check={
    param($stage)
    $cache=Get-Content -LiteralPath (Join-Path $build 'CMakeCache.txt') -Raw
    if ($cache -notmatch ('(?m)^NESRECOMP_GAME_VERSION:STRING='+[regex]::Escape($ReleaseVersion)+'\r?$')) { throw 'Build version does not match the requested release.' }
    if ($cache -match '(?m)^MONSTERPARTY_MOD_TESTS:BOOL=ON\r?$') { throw 'Developer mod probes must be off in a release build.' }
    if (-not (Test-Path -LiteralPath (Join-Path $stage 'assets/img/boxart.tga'))) { throw 'Missing launcher artwork.' }
}.GetNewClosure()
$readme=[IO.File]::ReadAllText((Join-Path $root 'docs/PLAYING.txt.in')).Replace('@VERSION@', $ReleaseVersion)
$extra=@{ 'MonsterParty-PERMISSIONS.md'=(Join-Path $root 'PERMISSIONS.md'); 'Game-LICENSE.md'=(Join-Path $root 'LICENSE.md') }
& (Join-Path $EngineRoot 'tools/package_cycle_windows.ps1') -ProjectRoot $root -Target 'MonsterPartyRecomp' -Title 'Monster Party' -BuildDir $build -Rom $Rom -EngineRoot $EngineRoot -RecompUi $RecompUi -SkipBuild:$SkipBuild -CMakeArgs @("-DNESRECOMP_GAME_VERSION=$ReleaseVersion",'-DMONSTERPARTY_MOD_TESTS=OFF') -ArchiveName "MonsterParty-$ReleaseVersion-windows-x64.zip" -AdditionalFiles $extra -ValidateStage $check -ReadmeText $readme
