<p align="center">
  <img src="branding/cuvee-icon-1024.png" width="88" alt="">
</p>
<h1 align="center">Cuvee — Play Windows games on Mac</h1>
<p align="center">
  Install Steam, sign in and launch compatible Windows games from one Mac library.<br>
Cuvee is free and open source. It runs games locally with Wine and Metal.
</p>
<p align="center"><strong>Apple Silicon (M1 or later) · macOS 15+ · Rosetta 2</strong></p>
<p align="center">
  <a href="https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.pkg"><img src="branding/download.svg" alt="Download Cuvee for Mac (PKG, 589 MB)" width="230"></a>
</p>
<p align="center">
  <a href="https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.pkg">PKG&nbsp;·&nbsp;589&nbsp;MB</a> &nbsp;·&nbsp;
  <a href="https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.dmg">DMG&nbsp;·&nbsp;654&nbsp;MB</a> &nbsp;·&nbsp;
  <a href="https://github.com/YesStonksMan/cuvee/releases/tag/v1.1.1">Preview&nbsp;1.1.1</a> &nbsp;·&nbsp;
  <a href="FRANCAIS.md">Lire en français</a>
</p>

![Cuvee 1.1.1 on macOS with the Steam launcher and five example game covers](branding/steam-library.png)

*Example Steam library in Cuvee 1.1.1. Games aren’t included. Compatibility varies by title.*

## Will my game run?

If your game offers a choice between DirectX 11 and 12, **choose DirectX 11**. The Mac download includes Metal through DXMT for DirectX 10 and 11, plus OpenGL. Games that require DirectX 12, Vulkan or kernel-level anti-cheat are outside this preview’s scope. Intel Macs aren’t supported.

**Known issue in 1.1.1** — A new Windows environment (called a *bottle*) may be missing `winemetal.dll`. This can prevent DirectX 10 and 11 games from starting. [See the proposed fix and test results](https://github.com/YesStonksMan/cuvee/pull/10).

## From download to first launch

1. **Install Cuvee.** Open the [PKG installer](https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.pkg) or drag Cuvee from the DMG into Applications. No Terminal, Homebrew or Xcode required.
2. **Set up Steam.** Open Cuvee and choose **Install** next to Steam in the sidebar. Sign in with your own account. macOS may offer to install Rosetta 2.
3. **Pick a game.** Install a compatible Windows game through Steam. Open **All games** in Cuvee, search for the title and click its cover to launch it.

> **Before opening the preview** — Cuvee uses an ad hoc signature and has no Apple notarization. macOS may block it. Check the [release files](https://github.com/YesStonksMan/cuvee/releases/tag/v1.1.1) and [SHA-256 checksums](https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/SHA256SUMS.txt). Keep Gatekeeper enabled. [Read the installation guide](packaging/INSTALL.txt).

## Inside Cuvee

- **Launchers.** Install Steam or Epic Games from the sidebar. Cuvee finds installed Steam games and displays their cover art. Open other games through their launcher.
- **Graphics.** Choose Metal or OpenGL for each bottle. With Metal, you can try MetalFX upscaling. Changes take effect the next time you launch.
- **Updates.** Cuvee checks for new releases. You decide when to install them. Your games and settings stay in your user folder. For a manual check, choose **Cuvee → Check for updates…**.

Found a game that works or one that won’t start? [Share a compatibility report](https://github.com/YesStonksMan/cuvee/issues/new) with the game title, Mac chip, macOS version, Cuvee version, graphics engine and how far you got. A successful launch and a playable match tell us different things.

## Steam FPS counter

Steam showing roughly twice the expected FPS? The [optional DXMT 0.81 source build](BUILD.md#steam-fps-counter) fixed that in a local test on *theHunter: Call of the Wild*. The 1.1.1 download still uses DXMT 0.80.

## For developers

[Build from source](BUILD.md#build) · [Game tests and limitations](BUILD.md#developer-build-test-results) · [CLI reference](BUILD.md#use) · [Changelog](CHANGELOG.md)

Cuvee builds Wine 11.0 from CodeWeavers’ public CrossOver 26.3 sources. This independent project has no affiliation with or endorsement from CodeWeavers, Valve or Epic Games. CodeWeavers funds much of Wine’s development. If CrossOver works for you, consider supporting it.

## License

Copyright © 2026 YesStonksMan and contributors. Cuvee’s app, scripts, icon and patches use [LGPL-2.1-or-later](LICENSE). [Third-party components](packaging/THIRD-PARTY-NOTICES.txt) retain their licenses. Game artwork and trademarks belong to their respective owners.
