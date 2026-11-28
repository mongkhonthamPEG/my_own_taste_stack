# my_own_taste_stack

One source of truth for my terminal setup. Goal: every machine I use gets aligned to this repo.

## Look (all tools match)

| | |
|---|---|
| Background | pure black `#000000` (OLED / Odyssey G7 friendly) |
| Accent | gold `#d4a73a` |
| Text | neutral `#e8e8e8`, muted `#a0a0a0`, dim `#707070` (no blue tint) |
| Font | [IoskeleyMono Nerd Font](https://github.com/ahatem/IoskeleyMono), size 17 in Herdr, ligatures on |

## Machines & origin

This config was **created on `PEngine`** (the origin / reference machine). Other machines align to it.
When you add a machine, add a row here and note anything that differs.

| Machine | OS | Hardware / display | Role | Added | Notes |
|---|---|---|---|---|---|
| `PEngine` | Windows 11 Pro | RTX 3060 Ti, Samsung Odyssey G7 | **origin** (all files in this repo come from here) | 2026-11-28 | Herdr zoom 1.6 tuned for the G7 |

Per-machine differences (zoom, font size, paths) go in the machine's own overrides, not in shared files:
`~/.profile.local.ps1` for the shell. If Herdr needs a different zoom on another screen, change it on that
machine and note it in the table's Notes column.

## Layout

| Path | Goes to | Notes |
|---|---|---|
| `herdr/settings.json` | `~/.config/herdr-app/settings.json` | theme `posh`, font, size, zoom 1.6, ligatures |
| `herdr/themes/posh.json` | `~/.config/herdr-app/themes/posh.json` | the black/gold theme |
| `oh-my-posh/theme.omp.json` | `~/.config/oh-my-posh/theme.omp.json` | gold path, `›` separators, no OS logo |
| `powershell/profile.ps1` | `~/Documents/PowerShell/Microsoft.PowerShell_profile.ps1` | PowerShell 7 profile |
| `windows-terminal/settings.json` | Windows Terminal `LocalState/settings.json` | |

## Use

```powershell
.\install.ps1            # repo -> this machine (existing files saved as *.bak)
.\install.ps1 -Capture   # this machine -> repo; then `git diff`, commit, push
```

`install.ps1` also downloads the font (needs `gh`) and patches Terminal-Icons so normal
folders are gold. Re-run after a Terminal-Icons update.

## Quality-of-life in the PowerShell profile

- **zoxide**: `z <dir>` jumps to frequent dirs (`winget install ajeetdsouza.zoxide`)
- **fzf / PSFzf**: `Ctrl+R` history, `Ctrl+T` files, `Alt+C` cd
- **PSReadLine**: history prediction list, Tab menu-complete, Up/Down prefix history search, no bell
- **Aliases**: `ll`, `..` `...` `....`, `g` (git), `which`, `touch`, `dex` (fzf-pick docker container and exec a shell)
- Terminal-Icons, CompletionPredictor

## Secrets / per-machine stuff

Never commit these. Put them in `~/.profile.local.ps1` (dot-sourced by the profile, last line), e.g.
`$env:OPENAI_API_KEY = "..."`.

## Not captured (yet)

- **Orca**: its settings live in an app database under `%APPDATA%\orca`, not a plain config file. Add it
  here once there is a file worth syncing.
- Windows PowerShell 5.1 profile (`Documents/WindowsPowerShell`): old and different; PowerShell 7 is the primary shell.
- Herdr `layouts/` and `keys.json` are still stock; add them if customized.

## Adding a new tool

Add one row to `$map` in `install.ps1`, copy the file into the repo, add a row to the table above.
