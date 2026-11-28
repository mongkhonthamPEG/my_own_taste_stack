# ─── Prompt ───────────────────────────────────────────────────────────────────
oh-my-posh init pwsh --config "$env:USERPROFILE\.config\oh-my-posh\theme.omp.json" | Invoke-Expression

# ─── Modules ──────────────────────────────────────────────────────────────────
Import-Module Terminal-Icons 2>$null
# PS7.4+ Import-PowerShellDataFile is too strict for Terminal-Icons theme files — reload via scriptblock
& (Get-Module Terminal-Icons) {
    Get-ChildItem "$PSScriptRoot\Data\icon-themes\*.psd1" -ErrorAction SilentlyContinue | ForEach-Object {
        $d = & ([scriptblock]::Create((Get-Content $_.FullName -Raw)))
        $script:iconThemes[$d.Name] = $d
    }
    Get-ChildItem "$PSScriptRoot\Data\color-themes\*.psd1" -ErrorAction SilentlyContinue | ForEach-Object {
        $d = & ([scriptblock]::Create((Get-Content $_.FullName -Raw)))
        $script:colorThemes[$d.Name] = $d
    }
    Set-TerminalIconsTheme -IconTheme devblackops -ColorTheme devblackops -ErrorAction SilentlyContinue
}
Import-Module CompletionPredictor -ErrorAction SilentlyContinue
Import-Module PSFzf

# ─── PSReadLine ───────────────────────────────────────────────────────────────
$interactiveConsole = [Environment]::UserInteractive -and -not [Console]::IsInputRedirected -and -not [Console]::IsOutputRedirected
if ($interactiveConsole) {
    Set-PSReadLineOption -PredictionSource HistoryAndPlugin
    Set-PSReadLineOption -PredictionViewStyle ListView
    Set-PSReadLineOption -BellStyle None
    Set-PSReadLineOption -HistorySearchCursorMovesToEnd
    Set-PSReadLineKeyHandler -Key Tab       -Function MenuComplete
    Set-PSReadLineKeyHandler -Key UpArrow   -Function HistorySearchBackward
    Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward
    Set-PSReadLineKeyHandler -Key Ctrl+d    -Function DeleteCharOrExit
}

# ─── fzf (PSFzf) ──────────────────────────────────────────────────────────────
if ($interactiveConsole) {
    Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'
    Set-PSReadLineKeyHandler -Key Alt+c -ScriptBlock { Invoke-FuzzySetLocation }
}

# ─── zoxide ───────────────────────────────────────────────────────────────────
Invoke-Expression (& { (zoxide init powershell | Out-String) })

# ─── Aliases & helpers ────────────────────────────────────────────────────────
Set-Alias ll Get-ChildItem

function ..   { Set-Location .. }
function ...  { Set-Location ..\.. }
function .... { Set-Location ..\..\.. }

function g { git @args }

function which {
    param($Name)
    (Get-Command $Name -ErrorAction SilentlyContinue).Source
}

function dex {
    param(
        [Parameter(Position=0)][string]$Container,
        [Parameter(Position=1)][string]$Shell
    )
    if (-not $Container) {
        $Container = docker ps --format '{{.Names}}' | fzf
        if (-not $Container) { return }
    }
    if (-not $Shell) {
        docker exec -it $Container sh -c 'command -v bash >/dev/null 2>&1 && exec bash || exec sh'
    } else {
        docker exec -it $Container $Shell
    }
}

function touch {
    param($Path)
    if (Test-Path $Path) { (Get-Item $Path).LastWriteTime = Get-Date }
    else { New-Item -ItemType File $Path | Out-Null }
}

# ─── Env & aliases ────────────────────────────────────────────────────────────
Set-Alias winfetch pwshfetch-test-1

# ─── Integrations ─────────────────────────────────────────────────────────────
if ($env:TERM_PROGRAM -eq "kiro") { . "$(kiro --locate-shell-integration-path pwsh)" }

# ─── Machine-local overrides (secrets, per-machine paths) — not in the repo ───
if (Test-Path "$HOME\.profile.local.ps1") { . "$HOME\.profile.local.ps1" }
