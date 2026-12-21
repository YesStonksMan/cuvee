# Cuvee

**Your Windows games, in one Mac app.**

Run compatible Windows games on your Apple Silicon Mac. Install launchers such as Steam and Epic Games,
find your games in one library, adjust graphics settings, and get updates from the app.
Cuvee has a native Mac interface in French and English.

[![Télécharger pour Mac — PKG](https://img.shields.io/badge/T%C3%A9l%C3%A9charger_pour_Mac-PKG-ff6a9a?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.pkg)

**Cuvee 1.1.1 · [Installateur PKG — recommandé](https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.pkg) · [Alternative DMG](https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.dmg) · [Notes de version](https://github.com/YesStonksMan/cuvee/releases/tag/v1.1.1)**

Apple Silicon (M1 or later) · macOS 15+ · Rosetta 2 · Free and open source

**Pour installer :** télécharger le PKG, l'ouvrir, puis lancer Cuvee depuis Applications.
Aucun Homebrew, Xcode ou terminal nécessaire.

*Cuvee réunit tes jeux Windows compatibles, tes lanceurs et tes réglages dans une app Mac.
Les mises à jour sont proposées directement dans l'app.*

> **Preview / Préversion.** Not notarized by Apple: macOS may ask you to allow the app in
> Privacy & Security after the first open attempt. This download includes Metal (DirectX 10/11)
> and OpenGL; Vulkan and DirectX 12 are not included. Game compatibility varies.

> Cuvee is an independent project, not affiliated with or endorsed by CodeWeavers, Valve or Epic Games.
> It builds Wine 11.0 from CodeWeavers' public CrossOver 26.3 source release and adds its own patches.
> Wine, CrossOver and the game launchers keep their owners' trademarks. CodeWeavers funds a large part
> of Wine's development; if CrossOver works for you, support it.

## Install on another Mac

Download the **[Mac installer (.pkg)](https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.pkg)** directly.
Open it and follow macOS Installer; Cuvee is installed in Applications. A `.dmg` is also
provided if you prefer to drag Cuvee into Applications. No Xcode, Homebrew or terminal is
needed to use this edition.

- **Apple Silicon (M1 or later), macOS 15 or later, Rosetta 2.** macOS may offer to install
  Rosetta when you first start a Windows program. Intel Macs are not supported by this package.
- **Preview, ad-hoc signed, not notarized.** macOS may block the download. After trying to
  open it, use System Settings → Privacy & Security → Open Anyway only if you trust this
  preview. Do not disable Gatekeeper. A warning-free release needs Developer ID signing
  and Apple notarization, which are not configured yet.
- Includes Wine, **Metal (DXMT) for DirectX 10/11**, OpenGL, and Wine Gecko.
  **Vulkan, MoltenVK and DirectX 12 are not included in the downloadable preview.** The
  source-build features and benchmarks below include optional engines absent from this package.
- Open Cuvee, install a launcher, and sign in with **your own account**. The installer
  contains no games, bottles, credentials or personal downloads. Each user's data lives in
  `~/Library/Application Support/Cuvee`; updates preserve it. Close games and Cuvee before updating.
- Licenses are inside `Cuvee.app/Contents/Resources/Licenses`. Each release also supplies a
  matching `Cuvee-VERSION-sources.tar.gz` archive and SHA-256 checksums.

*En français : télécharger le `.pkg` dans Releases, l'ouvrir, puis lancer Cuvee depuis
Applications. Mac Apple Silicon, macOS 15 minimum, Rosetta 2. Aucun outil de compilation
nécessaire. Préversion sans notarisation Apple : macOS peut demander une autorisation.
Metal (DirectX 10/11) et OpenGL inclus ; Vulkan et DirectX 12 absents de cette édition.
Installer un lanceur puis utiliser son propre compte. Jeux et sauvegardes restent personnels.*

## Updates in the app

Cuvee checks GitHub Releases at launch and at most once per day while running. A banner
announces newer versions. Use **Cuvee → Check for updates…** or Settings to download the
update, then **Install and quit Cuvee**. The downloaded PKG's SHA-256 is checked against
GitHub's release-asset digest before installation. Close games and launchers first; your
games and saves stay in your user folder. Automatic checks can be disabled in Settings.

For maintainers: change the three-part number in `VERSION` and push to `main`. The release
workflow builds and tests the engine and app, packages the installers and corresponding
sources, and publishes a GitHub Release. Reusing an already published version does not
replace its files. A failed build does not publish an update. Until Developer ID signing
and notarization are configured, published versions are marked as previews.

*En français : Cuvee signale les nouvelles versions. Menu Cuvee → Rechercher les mises à
jour…, puis télécharger et installer. Côté GitHub : augmenter `VERSION` et pousser sur
`main` déclenche la construction et la publication ; les utilisateurs choisissent quand installer.*

## Status

Tested on an Apple Silicon Mac with macOS 27, through Rosetta 2.

| Works | Not yet |
| --- | --- |
| Steam: login, store, library, Play button | 3DMark Time Spy (DX12): black screen, MoltenVK limits |
| DirectX 12 through VKD3D-Proton + DXVK's dxgi on VKD3D-Proton-MacOS's MoltenVK (`graphics dxmt` bottle, after `build-vkd3d-proton.sh`): 3DMark Steel Nomad from 3DMark scores 2,372 (3DMark's native Metal version: ~2,990 on the same Mac; Wine's own vkd3d: 265). PEAK with `-force-d3d12` runs Direct3D 12 at feature level 12_1 | |
| Steam overlay FPS counter ([optional DXMT 0.81 fix](#steam-fps-counter)) | DXVK (wined3d is used for D3D10/11) |
| D3D10/11 games through wined3d + MoltenVK (Kenshi, Brawlhalla tested) | Games with kernel anti-cheat |
| D3D10/11 on Metal through DXMT (Kenshi in game, 2560×1440); MetalFX upscaling not measured yet | Ubisoft Connect: installs, window stays white |
| Epic Games Launcher: install, update, sign-in screen | EA app: installer window shows, rest not verified yet |
| Battle.net: install, sign-in screen | Steam overlay menu (Shift+Tab) not verified |
| Dock icons named after the program ("Steam") | DLSS itself (NVIDIA hardware); DXMT maps a D3D11 game's DLSS option to MetalFX |

## What the patches do

All of them are in `patches/` and are applied by `build-wine.sh` on top of the pristine CodeWeavers source.

- **`steam-cmdline-flags.patch`** (kernelbase): adds `--no-sandbox --in-process-gpu --disable-gpu` to every
  `steamwebhelper.exe` (otherwise Steam's window stays black; Proton does something similar) and every
  `Battle.net.exe` (otherwise its sign-in window stays white), `--in-process-gpu --disable-gpu
  --disable-gpu-compositing` to `3DMark.exe` (otherwise its window stays black), and `-no-dwrite` to
  `gameoverlayui64.exe`/`gameoverlayui.exe` (otherwise the overlay's text, such as the FPS counter, is blank:
  Steam's VGUI draws it through DirectWrite, which renders nothing here; GDI text works).
- **`dock-app-name.patch`** (ntdll): CrossOver's code names each Dock icon after its program, but kept the `.exe`
  and named the first process after the loader. Cuvee drops the extension, capitalizes the name, names the first
  process after the program it starts, and shows Steam's window (owned by `steamwebhelper`) as "Steam".
- **`vulkan-soname-default.patch`** (win32u): Wine is configured without its own Vulkan loader; this points it at
  `libMoltenVK.dylib`.
- **`dxgi-warp-adapter.patch`** (dxgi): `EnumWarpAdapter` returned nothing; 3DMark Time Spy asks for the WARP
  software adapter at start-up and crashed on the empty result. It now gets the first hardware adapter, as DXVK does.
- **`gpu-luid-from-vulkan.patch`** (win32u): Wine gave the GPU a random LUID, so a program that matches its DXGI
  adapter against the Vulkan device's LUID (vkd3d, 3DMark Time Spy: "No DXGI adapter with given luid found") found
  nothing. The GPU now takes the LUID MoltenVK reports, which is also the one DXMT uses, with its top bit cleared:
  on some Macs that bit is set, and 3DMark reads the LUID as a signed number (it hung after Steel Nomad).
  `EnumAdapterByLuid` still accepts DXMT's form.
- **`wined3d-driver-version.patch`** (wined3d): the reported driver version followed the Windows version the
  calling program sees, and a program without a Windows 10 manifest sees Windows 8: its GPU then looked like a
  Windows 8 driver (9.x). It now follows the real version (31.x, as Windows 10 drivers).
- **`cef-gs-stackbase.patch`** (ntdll): on macOS `%gs:0x8` is not the TEB's stack base. CodeWeavers already patch
  the Chromium code that reads it in a few known `libcef.dll` versions; this adds 3DMark's CEF 3.2623.1397. Without
  it Blink took every thread for the main thread, its garbage collector waited 100 ms after each task for a thread
  it could not wake, and 3DMark's window ran at 0.4 frames per second (60 with the patch).
- **`mem-reset-undo.patch`** (ntdll): `VirtualAlloc(MEM_RESET_UNDO)` was refused (and Wine's header has the wrong
  value for it). Chromium locks its discardable memory with it, so every decoded image counted as purged and was
  decoded again for each tile: 3DMark's lists stuttered when scrolling (252 decodes in 12 s, 13 with the patch).
  On macOS `MEM_RESET` keeps the pages' contents, so the undo now succeeds there.
- **`vkd3d-steel-nomad.patch`** (vkd3d, Wine's Direct3D 12): three gaps 3DMark Steel Nomad hits in a row.
  `CreateSharedHandle` on a fence returned "not implemented" (DirectStorage); fences can now be shared within one
  process (not across processes: MoltenVK has no external semaphores). Readback/upload buffers created in another
  initial state were refused, Windows ignores a buffer's initial state. A non-array view (`Texture2D`) of an array
  texture kept every layer instead of one, which Metal rejects.
- **`dll-path-prepend.patch`** (ntdll): `WINEDLLPATH_PREPEND` is searched before Wine's own DLLs, so a bottle set to
  `graphics dxmt` loads DXMT's `d3d11`/`dxgi`/`d3d10core` instead of wined3d's. Wine's `d3d12` (vkd3d) does not
  work with DXMT's `dxgi`, so a program whose `.exe` imports `d3d12.dll` but not `d3d11.dll` (normal or delay-load
  imports) skips `WINEDLLPATH_PREPEND` and gets Wine's own `dxgi`; every other program keeps DXMT. A game that imports
  both (many Unreal Engine games) stays on DXMT and falls back to Direct3D 11 if it can. Most games load
  `d3d12.dll` at run time, so a program started with a Direct3D 12 switch (`-dx12` or `-d3d12` for Unreal,
  `-force-d3d12` for Unity, e.g. in Steam's launch options) also gets Wine's `dxgi`. Unity games still fall back to
  Direct3D 11 there: Unity creates a D3D11On12 device, which Wine does not implement (PEAK). 3DMark's adapter probes
  `adapter_info.exe` and `dxr_info.exe` also get Wine's `dxgi`, so the LUID they hand to the DX12 tests is the one
  those tests find. When `WINEDLLPATH_PREPEND_D3D12` is set, these Direct3D 12 programs get its directories instead
  of Wine's own DLLs: `cuvee` points it at VKD3D-Proton (see below), which has DXVK's D3D11On12 too.
- **`vkd3d-proton/in-process-shared-fence.patch`** (VKD3D-Proton, applied by `build-vkd3d-proton.sh`): VKD3D-Proton
  shares a fence through `VK_KHR_external_semaphore_win32`, which MoltenVK lacks, so `CreateSharedHandle` failed
  (3DMark: `0x887a0001`). A fence shared inside one process now gets an event handle as a token, resolved by
  `OpenSharedHandle`; sharing across processes still needs the extension.

`cuvee` also sets `WINE_SIMULATE_WRITECOPY=1` for Battle.net bottles (its CEF renderer crashes in a loop without it)
and passes Windows paths to `msiexec` (Wine's msiexec crashes on a raw Unix path).

Cuvee contains no code or binary taken from CrossOver's closed-source parts.

## Build requirements

- Apple Silicon Mac with Rosetta 2 (`softwareupdate --install-rosetta`), Xcode Command Line Tools.
- [Homebrew](https://brew.sh) and: `brew install bison flex mingw-w64 autoconf automake libtool pkgconf gettext`
- About 6 GB of disk for sources and build, plus your games.
- So far the build has only been checked on the author's Mac: if a step fails on a clean machine, please open an issue.
- MoltenVK, see below.
- `fetch-sources.sh` also downloads DXMT 0.80 (3Shain/dxmt, MIT) and Wine Gecko 2.47.4 (WineHQ, MPL),
  both SHA-256 checked.

## Build

The build directory must be reachable through a path without spaces, so use a symlink:

```bash
git clone https://github.com/YesStonksMan/cuvee.git ~/cuvee-src && ln -sn ~/cuvee-src ~/.cuvee
cd ~/.cuvee
./fetch-sources.sh    # CrossOver 26.3 sources, GNU nettle, DXMT, Wine Gecko; SHA-256 checked
./build-deps.sh       # x86_64 gmp, nettle, gnutls, freetype
./build-wine.sh       # Wine + patches -> dist/
./build-vkd3d-proton.sh   # optional: Direct3D 12 for dxmt bottles -> dist/lib/vkd3d-proton (llvm-mingw, meson, glslang)
./cuvee install       # copy dist/ and the CLI to ~/Library/Application Support/Cuvee/runtime
launcher/build.sh     # optional: /Applications/Cuvee.app
alias cuvee=~/.cuvee/cuvee   # put this in ~/.zshrc to type `cuvee` anywhere
```

`cuvee install` copies the build out of your project folder because apps started from the Finder cannot read
`~/Desktop` or `~/Documents`. Run it again after every rebuild, with Steam and games closed.

The first `cuvee install` then offers to install the game launchers (`cuvee setup` asks again).

`Cuvee.app` runs that installed copy, so run `cuvee install` first. Being started from the Finder, it does not see
shell variables such as `CUVEE_BOTTLES`.

`dist/` bundles gmp, nettle, gnutls and freetype. Do not redistribute it as is: its library
paths can point to the build machine, and it may contain optional personal-use binaries.
Use the release packager below, which allowlists files, removes those optional engines,
relocates dependencies, includes licenses and supplies corresponding sources.

### Steam FPS counter

Steam can report roughly twice the frame rate in Direct3D 11 games using DXMT.
The optional x64 build below keeps Steam’s own counter. It prevents the compiler
from turning both `Present` and `Present1` into jumps to the same entry point.
The patch leaves frame timing and Steam’s settings alone.

In a local test on theHunter: Call of the Wild, five Steam readings averaged
87.2 FPS while Metal measured 434 display intervals in 4.986 seconds (87.0 FPS).
Submitted frames can still differ from displayed frames, especially above the
monitor’s refresh rate. Other titles have not been verified.

This is a **source build option**. The 1.1.1 installer and the standard build
use DXMT 0.80. Use a bottle that already loads DXMT. For new bottles missing
`winemetal.dll`, see [the Wine placeholder fix](https://github.com/YesStonksMan/cuvee/pull/10)
before building Wine.

From the Cuvee checkout, after `./build-wine.sh` and before `./cuvee install`:

```bash
brew install meson ninja
git clone --branch v0.81 --depth 1 https://github.com/3Shain/dxmt.git src/dxmt-v0.81-src
git -C src/dxmt-v0.81-src submodule update --init --depth 1 include/native/directx
curl -fL --retry 3 https://github.com/3Shain/dxmt/releases/download/v0.81/dxmt-v0.81.tar.gz -o src/dxmt-v0.81.tar.gz
./build-dxmt-fps.sh
```

The script verifies the source revision, headers, archive and Metal library.
It rebuilds only x64 `d3d11.dll`, checks both presentation methods with and
without MetalFX using `tests/steam-present.py`, then stages the matching
DXMT 0.81 libraries in `dist/lib/dxmt`. Close Steam and games before running
`./cuvee install`. Select Metal (DXMT) in the bottle and keep Steam’s FPS
counter enabled. To restore the standard runtime, rerun `./build-wine.sh`
then `./cuvee install`. Restore the standard build before packaging an installer.

### MoltenVK

wined3d needs MoltenVK (Vulkan on Metal) for Direct3D 10/11. It has to be CodeWeavers' fork
(`src/sources/moltenvk`, Apache-2.0): the upstream Khronos build lacks `geometryShader`, `shaderCullDistance` and
`pipelineStatisticsQuery`, which wined3d requires. Building it needs full Xcode, so Cuvee does not ship it:

- if CrossOver is installed, `build-wine.sh` copies its `libMoltenVK.dylib` (tested: CrossOver 26.3);
- otherwise, build `src/sources/moltenvk` with Xcode and put `libMoltenVK.dylib` in `dist/lib/`.

Without it, Direct3D 10/11 games fall back to OpenGL 4.1, and many will crash.

## Build an installer

On a Mac with Xcode's command-line tools and Python 3.9+, after building Wine:

```bash
# Official DXMT source, including its exact pinned submodules (for source redistribution)
git clone --branch v0.80 --recurse-submodules https://github.com/3Shain/dxmt.git dxmt-source
curl -fL https://dl.winehq.org/wine/wine-gecko/2.47.4/wine-gecko-2.47.4-src.tar.xz \
  -o wine-gecko-2.47.4-src.tar.xz
python3 tests/packaging-test.py
python3 packaging/package.py --runtime "$PWD/dist" --sources "$PWD/src" \
  --dxmt-source "$PWD/dxmt-source" --gecko-source "$PWD/wine-gecko-2.47.4-src.tar.xz" \
  --output "$PWD/release" --version 1.1.1
```

Use the **actual patched source trees used to build the supplied runtime**, not a newer
checkout. When rebuilding from the release source archive, restore its `upstream/Wine`,
`GMP`, `GnuTLS`, `FreeType`, and `Nettle` trees to the locations used in `build-*.sh`;
the archive also contains DXMT with submodules and Wine Gecko's source tarball. The
`cuvee/` directory contains the matching scripts and patches. The archive is required
alongside the binaries when publishing a release.

Output: `.pkg` and `.dmg` containing a self-contained `Cuvee.app`, corresponding source archive, release
metadata, install notes and `SHA256SUMS.txt`. The packager never installs the app, modifies
a keychain, copies bottles, or changes the input runtime. It removes CrossOver-copied
MoltenVK and the optional VKD3D-Proton/Metal Shader Converter bundle. It fails if a bundled
Mach-O dependency is missing, points outside the app, or retains a non-system absolute
library path. Release packages currently use ad-hoc signatures and are not notarized.

The existing local developer build remains available. For an isolated launcher build:

```bash
launcher/build.sh --ad-hoc --no-install --output /tmp/cuvee-build/Cuvee.app
```

GitHub Actions runs the launcher build, shell syntax checks, updater tests and packaging tests.
A new `VERSION` on main triggers an engine build and publishes installers only after successful checks.

## Use

```bash
cuvee launchers             # steam epic ea battlenet ubisoft
cuvee add epic              # create the "Epic Games" bottle and install the launcher from Epic's site
cuvee open "Epic Games"     # start a bottle's launcher
cuvee create NAME           # empty Windows 10 bottle; cuvee remove NAME moves one to the Trash
cuvee set NAME graphics dxmt    # vulkan (default) | opengl | dxmt (Direct3D 10/11 on Metal)
cuvee set NAME metalfx on       # MetalFX upscaling, needs dxmt; cuvee settings NAME shows a bottle's settings
cuvee import Steam          # clone an existing CrossOver bottle named Steam (APFS clone, no extra disk)
cuvee game Steam 291550     # launch a game by its Steam app id, like the Play button
cuvee run NAME PROGRAM      # run any Windows program in bottle NAME
cuvee cfg NAME              # winecfg
cuvee stop NAME             # close bottle NAME as Windows does at shutdown (programs can save)
cuvee kill NAME             # stop everything in bottle NAME, without letting it save
```

Bottles live in `~/Library/Application Support/Cuvee/Bottles` (`CUVEE_BOTTLES` to change it). Extra Steam
arguments go in `CUVEE_STEAM_ARGS`. The app logs to `~/Library/Logs/Cuvee.log`.

Tips:

- wined3d picks its Vulkan renderer for D3D10/11 when MoltenVK is present; `graphics opengl` forces OpenGL.
- In a `graphics dxmt` bottle with `dist/lib/vkd3d-proton`, Direct3D 12 programs run VKD3D-Proton (`d3d12`,
  `d3d12core`) with DXVK's `dxgi`/`d3d11`/`d3d10core`, and the whole bottle uses VKD3D-Proton-MacOS's MoltenVK 1.4
  (`DYLD_LIBRARY_PATH`, ahead of win32u's own rpath) so win32u and DXVK see the same GPU LUID, which 3DMark matches.
  Direct3D 10/11 programs keep DXMT. A game that picks Direct3D 12 at run time needs its switch (`-dx12`, `-d3d12`,
  `-force-d3d12`) in Steam's launch options. `build-vkd3d-proton.sh` builds `d3d12`/`d3d12core` from VKD3D-Proton-MacOS
  v4.5's pinned sources and takes DXVK's DLLs, the MoltenVK build and Apple's `libmetalirconverter.dylib` (Metal
  Shader Converter runtime, Apple's license) from its v4.5 release, SHA-256 checked; see `dist/lib/vkd3d-proton/PROVENANCE.txt`.
- Without `dist/lib/vkd3d-proton`, a dxmt bottle runs Direct3D 12 on Wine's vkd3d and turns on MoltenVK's Metal argument
  buffers (`MVK_CONFIG_USE_METAL_ARGUMENT_BUFFERS=1`): without them Metal allows 128 textures per shader (Steel Nomad
  needs more). Vulkan bottles keep them off: wined3d's geometry shaders break with them.
- FSR is a setting inside each game. MetalFX with `graphics dxmt` renders fewer pixels and scales the image up
  (factor 2 by default; `d3d11.metalSpatialUpscaleFactor` in a `dxmt.conf` changes it, see DXMT's documentation).
- `tests/steam-fps-test.sh LABEL DIST BOTTLE` launches Steam and Brawlhalla (must be installed), captures the
  FPS counter corner to `tests/out/`, then closes Brawlhalla and Steam. Needs Accessibility and Screen Recording
  permission for your terminal. Do not run it while you play.
- `tests/d3dred.c` is a minimal D3D11 window: `x86_64-w64-mingw32-gcc tests/d3dred.c -o d3dred.exe -ld3d11 -ldxgi -ldxguid -mwindows`.
- `tests/d3d12green.c` (clear only) and `tests/d3d12tri.c` (HLSL compiled at run time, one triangle) are minimal D3D12
  windows; each prints every call's HRESULT and the frame count after 20 s:
  `x86_64-w64-mingw32-gcc tests/d3d12tri.c -o d3d12tri.exe -ld3d12 -ldxgi -ldxguid -ld3dcompiler -mwindows`.

## License

Copyright (C) 2026 YesStonksMan and contributors.

Cuvee's scripts, app, icon and patches are released under the GNU Lesser General Public License v2.1 or later,
the license of Wine (see `LICENSE`). Wine, CrossOver's source release, MoltenVK, DXMT and Wine Gecko belong to their respective
authors and keep their own licenses.
