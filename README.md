<h1 align="center">
  <img loading="lazy" src="readme-res/banner.png"/>
</h1>
<p align="center">
  <a href="https://github.com/blxyzY/ZEST1CA/blob/seventeen36/LICENSE"><img loading="lazy" src="https://img.shields.io/github/license/blxyzY/ZEST1CA?style=for-the-badge&logo=github"/></a>
  <a href="https://github.com/blxyzY/ZEST1CA/commits/seventeen36"><img loading="lazy" src="https://img.shields.io/github/last-commit/blxyzY/ZEST1CA/seventeen36?style=for-the-badge"/></a>
  <a href="https://github.com/blxyzY/ZEST1CA/stargazers"><img loading="lazy" src="https://img.shields.io/github/stars/blxyzY/ZEST1CA?style=for-the-badge"/></a>
</p>
<p align="center"><b>ProjectZesT</b> is a custom One UI 9.0 (Android 17) firmware for Samsung Galaxy devices.</p>

# What is ProjectZesT?
**ProjectZesT** is a custom firmware for Samsung Galaxy devices built on top of Samsung's **One UI 9.0 (Android 17 / SDK 37)**, designed to deliver a refined, fluid, and heavily customizable One UI experience with modern iOS-inspired visual enhancements and system-level optimizations.

The ProjectZesT build system automatically compiles the required tools, downloads and extracts source & target firmware components, applies patches and native mods, and generates a flashable ZIP package for the target device.

### Dual-Base Architecture (`qssi` & `essi`)
ProjectZesT supports building for both **Snapdragon** and **Exynos / non-Snapdragon** Samsung Galaxy targets using two matched One UI 9.0 (Android 17 / SDK 37) source bases:
- **`qssi`** (`unica/configs/qssi.sh`) — Based on **Galaxy A36 5G (`SM-A366B`, Snapdragon 6 Gen 3 / `sm6475`)** for Qualcomm Snapdragon devices.
- **`essi`** (`unica/configs/essi.sh`) — Based on **Galaxy A35 5G (`SM-A356B`, Exynos 1380 / `s5e8835`)** for Exynos and non-Snapdragon devices.

Any form of contribution, suggestion, bug report, or feature request is welcome.

# Features
### Core features:
- Based on **One UI 9.0 (Android 17 / SDK 37)** (`SM-A366B` QSSI & `SM-A356B` ESSI)
- EROFS powered
- Galaxy AI support
  - Audio eraser
  - Browsing assist
  - Call assist
  - Drawing assist
  - Interpreter
  - Note assist
  - Now brief
  - Photo assist
  - Semantic search
  - Transcript assist
  - Writing assist
- High-end animations & ColorOS-inspired fluid scroll physics
- Native/live blur support
- AOD clock transition support
- Adaptive color tone & refresh rate support
- Extra brightness & Outdoor mode support
- Picture remaster, Object/Shadow/Reflection eraser & Image clipper
- Multi-user & Samsung DeX support*
- Camera privacy toggle support
- Debloated from useless system services and bloatware
- Dual Messenger available for all apps
- Custom FlipFont & SF Pro font support
- Auto PIN confirm with 4 digits
- [BluetoothLibraryPatcher](https://github.com/3arthur6/BluetoothLibraryPatcher) integrated
- [KnoxPatch](https://github.com/salvogiangri/KnoxPatch) integrated
- Extra CSC features enabled (Call recording, Hiya, Network speed in status bar, AltZLife)

\* DeX via HDMI is not available on devices without USB-C DP support.

### ProjectZesT Exclusive features:
- **ZesT Exclusive Settings** with modern themed UI & live theme switcher
- **Control Center** (iOS-style liquid glass, built-in SF Pro font fallback & multi-language support)
- **Dynamic Island** native SystemUI integration
- **iOS Volume Bar** with compact capsule & long-press full audio mixer
- **iOS 27 Status Bar Icons**
- **iOneUi + FluidMotion** native unlock & shade animations (conflict-free)
- **Device Spoofer** (multi-preset, including Galaxy S26 Ultra)
- **Hide Personal Info** & **Font Manager**
- **Integrated OTA Updater**
- Native/live blur & Vulkan renderer toggles
- Key attestation spoof ([TrickyStore](https://github.com/5ec1cff/TrickyStore)) options*
- Play Integrity Fix integrated
- Ability to hide installed apps ([Hide My Applist](https://github.com/Dr-TSNG/Hide-My-Applist)) & hide developer options
- Allow app downgrade, old `targetSdk`, and secure screenshot toggles
- Screenshot/screen recording detection toggle
- Unlimited backup storage on Google Photos
- Games FPS unlock toggle

\* Requires a valid keybox.

# Licensing
This project is licensed under the terms of the [GNU General Public License v3.0](LICENSE). External dependencies might be distributed under a different license, such as:
- [android-tools](https://github.com/nmeum/android-tools), licensed under the [Apache License 2.0](https://github.com/nmeum/android-tools/blob/master/LICENSE)
- [apktool](https://github.com/iBotPeaches/Apktool), licensed under the [Apache License 2.0](https://github.com/iBotPeaches/Apktool/blob/master/LICENSE.md)
- [erofs-utils](https://github.com/sekaiacg/erofs-utils/), dual license ([GPL-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/GPL-2.0), [Apache-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/Apache-2.0))
- [img2sdat](https://github.com/xpirt/img2sdat), licensed under the [MIT License](https://github.com/xpirt/img2sdat/blob/master/LICENSE)
- [platform_build](https://android.googlesource.com/platform/build/) (ext4_utils, f2fs_utils, signapk), licensed under the [Apache License 2.0](https://source.android.com/docs/setup/about/licenses)

# Credits
A special thanks goes to the following for their invaluable contributions in no particular order:
- **[Salvo Giangreco (salvogiangri)](https://github.com/salvogiangri)** for creating the original [UN1CA](https://github.com/salvogiangri/UN1CA) build system and KnoxPatch
- **[ShaDisNX255](https://github.com/ShaDisNX255)** for his [NcX ROM](https://github.com/ShaDisNX255/NcX_Stock)
- **[DavidArsene](https://github.com/DavidArsene)**, **[paulowesll](https://github.com/paulowesll)**, **[Simon1511](https://github.com/Simon1511)**, **[ananjaser1211](https://github.com/ananjaser1211)**, **[Fede2782](https://github.com/Fede2782)**, **[iDrinkCoffee](https://github.com/iDrinkCoffee-TG)**, and **[RisenID](https://github.com/RisenID)**
- **[LineageOS Team](https://www.lineageos.org/)** for their original [OTA updater implementation](https://github.com/LineageOS/android_packages_apps_Updater)
- *All ProjectZesT contributors, testers, and users ❤️*
