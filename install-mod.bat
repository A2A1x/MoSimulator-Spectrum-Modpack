@echo off
rem Installs a SpectrumMod (GammaRay) release zip into MoSim V26's Mods folder on Windows, replacing any older version.
rem macOS/Linux: use install-mod.sh instead.
rem Double-click to use the newest SpectrumMod Windows zip in Downloads, or drag a zip onto this file.
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "$zip = '%~1';" ^
  "if (-not $zip) { $zip = Get-ChildItem \"$env:USERPROFILE\Downloads\SpectrumMod*Windows*.zip\" -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1 -ExpandProperty FullName };" ^
  "if (-not $zip -or -not (Test-Path $zip)) { Write-Host 'Could not find a SpectrumMod Windows zip in Downloads. Drag the zip onto install-mod.bat.'; exit 1 };" ^
  "$tmp = Join-Path $env:TEMP ('spectrummod-' + [guid]::NewGuid());" ^
  "try {" ^
  "  Expand-Archive $zip $tmp;" ^
  "  if (-not (Get-ChildItem \"$tmp\reefscape_spectrummod\*\modpack.json\" -ErrorAction SilentlyContinue)) { Write-Host \"$zip isn't a MoSim V26 SpectrumMod build (no reefscape_spectrummod\...\modpack.json inside). 2025 builds are for MoSimulator v25.\"; exit 1 };" ^
  "  $mods = \"$env:USERPROFILE\AppData\LocalLow\CascadeStudios\MoSim\Mods\";" ^
  "  New-Item -ItemType Directory $mods -Force | Out-Null;" ^
  "  if (Test-Path \"$mods\reefscape_spectrummod\") { Remove-Item \"$mods\reefscape_spectrummod\" -Recurse -Force };" ^
  "  Move-Item \"$tmp\reefscape_spectrummod\" $mods;" ^
  "  Write-Host \"Installed $(Split-Path $zip -Leaf) to $mods\reefscape_spectrummod\";" ^
  "  Write-Host \"Restart MoSim if it's open, then pick the SpectrumMod modpack in robot setup.\"" ^
  "} finally { if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force } }"
pause
