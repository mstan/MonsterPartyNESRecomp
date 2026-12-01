# Release checklist

1. Update the project/build versions and player instructions together.
2. Build the Windows launcher with `tools/build.ps1`, then package with
   `tools/make_release.ps1` (the engine's packager). Keep the complete dependency set in the ZIP.
3. Build and package Linux on the supported baseline with `tools/build-linux.sh`
   (the engine's AppImage build).
4. Run the round matrix and real catalog checks from `tests/widescreen/validate.py`.
   Check Windows launcher screens with `tests/launcher.py` in an isolated runtime.
   Use `tests/linux_release.py` for AppImage gameplay comparisons, and
   `tests/linux_launcher.py` under Xvfb for picker and user-data checks.
5. Inspect actual gameplay screenshots and both packaged launchers. Verify
   windowed defaults, normal owner-facing audio, and Aspect as the only
   widescreen option.
6. Audit source history and final assets for ROMs, personal files and credentials.
   Do not ship diagnostic captures, test software renderers, or loading-speed mods.
   Generate `SHA256SUMS.txt` for both platform assets.
7. Commit finished work, tag the version, and publish the two assets plus checksums.
   Verify the public tag, release links and downloaded asset hashes.

On Linux the engine's AppImage keeps settings, saves and mod state beside the
AppImage and refreshes only the pristine packages it ships.

Clean disposable staging, extraction and test runtime directories after release.
Preserve required evidence and owner playtest profiles, and record retained
temporary data and its cleanup needs in the issue tracker.
