# MoSimulator Public Repository
Welcome to the official repository for the public release of the MoSimulator source code. This source code will allow you to get started on building your first robot mod. For more information, please visit the [MoSim Website](https://mosimulator.com/).

## Modding Documentation
All of the modding documentation is located on the website here: [Modding Documentation](https://docs.mosimulator.com/).

## SpectrumMod: GammaRay (3847)
This fork adds **SpectrumMod**, a modpack with Spectrum 3847's 2025 robot, GammaRay, driven by the poses and scoring sequence from Spectrum's robot code. See [GAMMARAY_CHANGELOG.md](GAMMARAY_CHANGELOG.md) for what's in each version.

[![GammaRay teaser](TeaserVideo/Thumbnail.png)](https://youtu.be/1Y1DCv1BIts)

[Watch the teaser on YouTube](https://youtu.be/1Y1DCv1BIts)

### Install
SpectrumMod is built for **MoSim V26**. Get it either way:

- **Steam Workshop:** subscribe to [SpectrumMod on the Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3848876380)
- **GitHub:** download the V26 zip for your OS from [Releases](https://github.com/A2A1x/MoSimulator-Spectrum-Modpack/releases), then install it with the script for your OS. Each one finds the newest SpectrumMod zip in your Downloads folder (or takes a zip you give it) and replaces any older version:
  - **Windows:** double-click [install-mod.bat](install-mod.bat), or drag the zip onto it
  - **macOS / Linux:** run `bash install-mod.sh` in Terminal ([install-mod.sh](install-mod.sh)), or `bash install-mod.sh path/to.zip`

Restart MoSim after installing, then pick the **SpectrumMod** modpack and **GammaRay** in robot setup: MoSim only loads the modpacks players have picked. To install by hand, put the `reefscape_spectrummod` folder from inside the zip into MoSim's `Mods` folder:

| OS | Mods folder |
|---|---|
| Windows | `%USERPROFILE%\AppData\LocalLow\CascadeStudios\MoSim\Mods` |
| macOS | `~/Library/Application Support/com.mosimulator.mosimulator/Mods` |
| Linux | `~/.config/unity3d/CascadeStudios/MoSim/Mods` |

**2025 builds** (MoSimulator v25) are still on [Releases](https://github.com/A2A1x/MoSimulator-Spectrum-Modpack/releases) under the `gammaray-2025-*` tags, with the install scripts from those releases.

### Playing GammaRay
- Scores L1–L4 off the front or back, whichever side faces the reef
- Auto-align left/right picks the branch; the wrist turns toward it
- Ground coral intake by default; **Robot Special** toggles human player station intake
- **Intake Mode Toggle** (D-pad left) while intaking flips the ground coral/algae intake to the other side; scoring resets it to the front
- Algae from the ground, stack and low/high reef; barge and processor scoring
- Works at either alliance's reef: front/back and left/right branch follow the reef you're at, so you can steal algae from the other side
- Robot Signal Light: solid orange while disabled, blinking while enabled
- Chains and belts run with the mechanisms they drive, turning their sprockets and pulleys; the elevator belts follow the carriage

Tested on MoSim V26 (Windows).

### Building
The mod lives in `Assets/Prefabs/Games/Reefscape/Robots/Mods/SpectrumMod` (robot code: `3847/GammaRay.cs`). In Unity, select `ReefscapeModpack.asset`, then **Tools > Modding > Full Build Selected Modpack (All Platforms)** builds Windows, macOS and Linux into `BuiltMods/reefscape_spectrummod/<platform>` (**Build Selected Modpack** builds Windows only). The version comes from `modpackVersion` in `ReefscapeModpack.asset`. Then [install-mod.ps1](install-mod.ps1) installs the Windows build into your local MoSim, and `install-mod.ps1 -Zip` zips each platform as `Releases/SpectrumMod-V26-v<version>-<OS>.zip` (a build tool; the install scripts above are for players). **Tools > Modding > Steam Workshop Uploader** publishes to the Workshop.

The animated chains and belts are baked from the CAD meshes by **Tools > GammaRay > Bake Chains and Belts** ([GammaRayChainBeltBaker.cs](Assets/Editor/GammaRayChainBeltBaker.cs)); rerun it after changing the model.

### Branches
- `v26`: GammaRay for MoSim V26
- `SpectrumMod`: the last 2025 (MoSimulator v25) build

<br>
Note: MoSimulator's source code is protected by a custom proprietary license. By downloading or interacting with this repository, you agree to the terms outlined in the LICENSE file.
