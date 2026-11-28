# Usage:  .\install.ps1            repo -> this machine (backs up existing files as *.bak)
#         .\install.ps1 -Capture   this machine -> repo (then review + commit)
param([switch]$Capture)

$wt = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
$map = @(  # repo path => machine path
  @('herdr\settings.json',         "$HOME\.config\herdr-app\settings.json"),
  @('herdr\themes\posh.json',      "$HOME\.config\herdr-app\themes\posh.json"),
  @('oh-my-posh\theme.omp.json',   "$HOME\.config\oh-my-posh\theme.omp.json"),
  @('powershell\profile.ps1',      "$HOME\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"),
  @('windows-terminal\settings.json', $wt)
)
foreach ($m in $map) {
  $repo = Join-Path $PSScriptRoot $m[0]; $mach = $m[1]
  if ($Capture) { Copy-Item $mach $repo -Force; continue }
  New-Item -ItemType Directory -Force (Split-Path $mach) | Out-Null
  if (Test-Path $mach) { Copy-Item $mach "$mach.bak" -Force }
  Copy-Item $repo $mach -Force
}
if ($Capture) { Write-Host 'Captured. Review with git diff.'; return }

# Font: IoskeleyMono Nerd Font (Herdr loads from its fonts/ folder)
$fonts = "$HOME\.config\herdr-app\fonts"
if (-not (Test-Path "$fonts\IoskeleyMonoNerdFont-Regular.ttf")) {
  $tmp = Join-Path $env:TEMP 'iosk'; New-Item -ItemType Directory -Force $tmp | Out-Null
  gh release download -R ahatem/IoskeleyMono -p 'IoskeleyMono-NerdFont.zip' -D $tmp --clobber
  Expand-Archive "$tmp\IoskeleyMono-NerdFont.zip" $tmp -Force
  New-Item -ItemType Directory -Force $fonts | Out-Null
  'Regular','Bold','Italic','BoldItalic' | % { Copy-Item (Get-ChildItem $tmp -Recurse -Filter "IoskeleyMonoNerdFont-$_.ttf" | select -First 1).FullName $fonts }
  Write-Host "Fonts copied to $fonts. Also install them in Windows (right-click > Install) for Windows Terminal."
}

# Terminal-Icons: gold default folder color (edit is lost on module update; re-run this)
$psm1 = Get-ChildItem "$HOME\Documents\PowerShell\Modules\Terminal-Icons" -Recurse -Filter Terminal-Icons.psm1 -ErrorAction SilentlyContinue | select -First 1
if ($psm1) {
  Copy-Item $psm1.FullName "$($psm1.FullName).bak" -Force
  (Get-Content $psm1.FullName) -replace "(Directories\[''\]\s*=\s*)\`$colorReset", '$1"$([char]27)[38;2;212;167;58m"' | Set-Content $psm1.FullName
}
Write-Host 'Done. Restart Herdr / open a new terminal.'

# Enable the secret-blocking pre-commit hook in this clone
git -C $PSScriptRoot config core.hooksPath .githooks
