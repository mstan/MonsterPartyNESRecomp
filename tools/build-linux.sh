#!/usr/bin/env bash
# Title policy only; platform orchestration belongs to the pinned engine.
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
NES_ENGINE="${NESRECOMP_ROOT:-$REPO/nesrecomp}"
APP_NAME="Monster Party"
CMAKE_TARGET="MonsterPartyRecomp"
ROM_EXTS="nes"                             # AppRun auto-finds *.nes next to the AppImage
EXTRA_ARGS=""
REGEN_CMD=""                               # generated C is produced in the build tree at configure
PREBUILD_CMD=""
POSTBUILD_CMD=""
PROD_CMAKE_FLAGS=( -DMONSTERPARTY_MOD_TESTS=OFF )
DEBUG_CMAKE_FLAGS=( -DNESRECOMP_DEV_UI=ON )
source "$NES_ENGINE/tools/build_cycle_linux.sh" "$@"
