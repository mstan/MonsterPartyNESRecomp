# Building Monster Party

Clone with submodules and supply your original Monster Party (USA) ROM:

```sh
git clone --recursive https://github.com/mstan/MonsterPartyNESRecomp.git
cd MonsterPartyNESRecomp
```

Place `monsterparty.nes` in the repository root, or pass its location to the
build script. The build checks that it matches the supported USA release.
ROMs and generated game data must stay out of source control and release assets.

## Windows

Install Visual Studio 2022 with the C++ workload, CMake 3.20+ and Python 3.11+.
Both scripts call the engine's shared Windows build and packager
(`nesrecomp/tools/build_cycle_windows.ps1`, `package_cycle_windows.ps1`).

```powershell
.\tools\build.ps1 -BuildDir build-release
.\tools\make_release.ps1 -BuildDir build-release -SkipBuild
```

Pass `-Rom` to use a ROM elsewhere. The packager refuses a build whose version
differs from `-ReleaseVersion` or that has the developer mod probes on.

## Linux

Install a C/C++ toolchain, CMake, Ninja, Python 3.11 or newer, SDL2 2.24 or newer,
and OpenGL development libraries. For example, on Ubuntu 24.04:

```sh
sudo apt install build-essential cmake ninja-build python3 libsdl2-dev libgl-dev
bash tools/build-linux.sh --rom monsterparty.nes --version 0.1.2
```

`tools/build-linux.sh` sources the engine's Linux build
(`nesrecomp/tools/build_cycle_linux.sh`, the one every NES title uses): it builds
and packages an AppImage under `release-linux/`, with pinned, SHA-256-checked
linuxdeploy and appimagetool. It does not include a ROM.

## Working on the game

Game integrations live in `src/`, the widescreen package in `mods/`, and
reproducible checks in `tests/`. The engine and launcher are pinned submodules;
update their pins deliberately.

See [validation](development/VALIDATION.md) for content coverage and known
limitations, and [widescreen development](development/WIDESCREEN.md) for rendering
and camera details. Automated runs use hidden or headless windows and muted
output. Keep temporary build/capture data bounded and clean it up after use.
