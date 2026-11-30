# Installs the built SpectrumMod into MoSim's Mods folder, or zips it for players (MoSim V26).
# Build first in Unity: select ReefscapeModpack.asset, then Tools > Modding > Full Build Selected Modpack (All Platforms)
# (or Build Selected Modpack for Windows only). The build lands in BuiltMods\reefscape_spectrummod\<platform>.
#   .\install-mod.ps1          # install the Windows build locally
#   .\install-mod.ps1 -Zip     # Releases\SpectrumMod-V26-v<modpack version>-<OS>.zip for each built platform
param([switch]$Zip)
$ErrorActionPreference = "Stop"

$root = $PSScriptRoot
$id = "reefscape_spectrummod"
$built = "$root\BuiltMods\$id"
$platforms = [ordered]@{ Windows = "standalonewindows64"; MacOS = "standaloneosx"; Linux = "standalonelinux64" }

if (-not $Zip) {
    $src = "$built\$($platforms.Windows)"
    if (-not (Test-Path "$src\modpack.json")) { throw "No Windows build in $src - build the mod in Unity first." }
    $dest = "$env:USERPROFILE\AppData\LocalLow\CascadeStudios\MoSim\Mods\$id"
    # Replace, never merge
    if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
    New-Item -ItemType Directory $dest | Out-Null
    Copy-Item $src $dest -Recurse
    Get-ChildItem "$dest\$($platforms.Windows)" | Format-Table Name, Length, LastWriteTime
    Write-Host "Installed to $dest. Restart MoSim if it's open."
    return
}

# Named after the modpack version, e.g. SpectrumMod-V26-v1.0.0-MacOS.zip ("V26" keeps them apart from the 2025 zips)
$asset = "$root\Assets\Prefabs\Games\Reefscape\Robots\Mods\SpectrumMod\ReefscapeModpack.asset"
$version = [regex]::Match((Get-Content $asset -Raw), 'modpackVersion: (\S+)').Groups[1].Value
New-Item -ItemType Directory "$root\Releases" -Force | Out-Null
foreach ($os in $platforms.Keys) {
    $src = "$built\$($platforms[$os])"
    if (-not (Test-Path "$src\modpack.json")) { Write-Host "No $os build in $src, skipped."; continue }
    # Only Full Build rebuilds every platform, so another platform's folder can hold an older build
    $builtVersion = (Get-Content "$src\modpack.json" -Raw | ConvertFrom-Json).version
    if ($builtVersion -ne $version) { Write-Host "$os build is v$builtVersion, not v$version - rebuild all platforms. Skipped."; continue }
    # The zip holds reefscape_spectrummod\<platform>\..., the layout MoSim loads from its Mods folder
    $stage = "$env:TEMP\mod-zip\$id"
    if (Test-Path "$env:TEMP\mod-zip") { Remove-Item "$env:TEMP\mod-zip" -Recurse -Force }
    New-Item -ItemType Directory $stage | Out-Null
    Copy-Item $src $stage -Recurse
    $zipPath = "$root\Releases\SpectrumMod-V26-v$version-$os.zip"
    Compress-Archive -Path $stage -DestinationPath $zipPath -Force
    Write-Host "Wrote $zipPath"
}
Remove-Item "$env:TEMP\mod-zip" -Recurse -Force -ErrorAction SilentlyContinue
