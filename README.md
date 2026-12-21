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
| `PEngine` | Windows 11 Pro | RTX 3060 Ti, Samsung Odyssey G7 | **origin** (the Windows files under Layout come from here) | 2026-11-28 | Herdr zoom 1.6 tuned for the G7 |
| `mongkhonthamhomelab` | Ubuntu Server 24.04 (headless) | Lenovo Y520-15IKBN, i7-7700HQ / 8 GB, GTX 1050 Ti (nouveau), laptop screen as local console | homelab server, reached over Tailscale SSH (Herdr / Rex) | 2026-11-28 | Not aligned yet: zsh + Oh My Zsh + starship, **Catppuccin Mocha** colours (not black/gold). Local laptop screen runs kmscon on tty1 (DejaVu Sans Mono 14). No ligatures anywhere on this machine; over SSH the client terminal (Herdr on PEngine) does the font + ligatures. Tools via Homebrew (`Brewfile`). See *Homelab: fonts & console* |
| `mongkhonthams-macbook-pro` | macOS | MacBook Pro | client: Rex app → homelab session "Base Homelab" over Tailscale | 2026-12-12 | Not aligned yet. Config captured as-is under `mac/` (2026-12-21): starship uses **Monokai Spectrum** colours, not black/gold. Rex: **OpenMono Nerd** size 17, theme "Dracula+ Black". Daily apps: Orca and Rex. Otty, Ghostty and Herdr are no longer used, so they are not captured. See *Mac* |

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

**From `mongkhonthamhomelab`** (captured as-is, not aligned to the look above yet):

| Path | Goes to | Notes |
|---|---|---|
| `zsh/zshrc` | `~/.zshrc` | Oh My Zsh (git, autosuggestions, syntax-highlighting), eza `ls`/`ll`/`lt`, `bat` as `cat`, zoxide, fzf, starship, vivid catppuccin-mocha, fastfetch on login, `cc` = Claude in tmux |
| `starship/starship.toml` | `~/.config/starship.toml` | Catppuccin Mocha powerline prompt |
| `fastfetch/config.jsonc` | `~/.config/fastfetch/config.jsonc` | separate `ssd` / `hdd` disk lines (homelab-specific) |
| `btop/btop.conf` | `~/.config/btop/btop.conf` | theme `monokai` |
| `tmux/tmux.conf` | `~/.tmux.conf` | strips italics (kmscon can't render them) |
| `foot/foot.ini` | `~/.config/foot/foot.ini` | local console terminal, Catppuccin colours |
| `Brewfile` | `brew bundle` | bat, btop, eza, fd, fzf, gh, lazydocker, starship, vivid, zoxide |
| `console/kmscon.conf` | `/etc/kmscon/kmscon.conf` | font for the laptop-screen console |
| `console/profile` | `~/.profile` | starts `cage -- foot` on tty1 (see note below) |
| `bash/bashrc` | `~/.bashrc` | stock Ubuntu + `cc` alias + `~/.local/bin` on PATH (bash is only a fallback; login shell is zsh) |
| `claude/settings.json` | `~/.claude/settings.json` | Claude Code: theme `dark`, push + input-needed notifications, Rex `SessionStart` hook |

### Mac

Captured from `mongkhonthams-macbook-pro` (as-is, not aligned to the look above yet):

| Path | Goes to | Notes |
|---|---|---|
| `mac/zshrc` | `~/.zshrc` | Oh My Zsh (theme off) + starship, eza / bat / rg / fd / dust / btm / lazygit / delta aliases, fzf, autosuggestions + history-substring-search + syntax-highlighting + zoxide **loaded last** (with warnings if an installer appends after them) |
| `mac/zshrc.local.example` | `~/.zshrc.local` | bun / pyenv / pnpm and other installer PATH lines. The real `~/.zshrc.local` stays on the machine |
| `mac/starship.toml` | `~/.config/starship.toml` | two-line prompt, Monokai Spectrum palette |
| `mac/rex/init.lua` | `~/.config/rex/init.lua` | only loads the `leaf` plugin; written by `leaf rex install`, so `install.sh` does not copy it |
| `mac/Brewfile` | `brew bundle --file mac/Brewfile` | tools the aliases call, the `leaf` and `orca` taps, Orca app, IoskeleyMono font |
| `mac/install.sh` | | `mac/install.sh [--brew]` repo → machine (`.bak` first); `--capture` copies `starship.toml` back |

- **Daily tools:** Orca (daily) and Rex (general use, not tied to one project).
- **Rex font and theme** live in the app's preferences (`com.superlogical.rex`): font `OpenMono Nerd`, size 17, dark theme
  "Dracula+ Black" (a Ghostty theme imported as a 43 KB colour blob, so it is not copied here).
- **Not capturable:** Orca (`~/Library/Application Support/orca`) and Rex (`~/Library/Application Support/rex`) keep databases,
  sockets and session / SSH keys. Never copy those folders into this repo.
- **Retired on the Mac:** Otty, Ghostty and Herdr (app and CLI). Their configs are not in the repo.
- `mac/zshrc` is hand-maintained: the live `~/.zshrc` collects blocks from installers, so capturing it blindly would put
  machine paths back in.

### Homelab: fonts & console

- **Over SSH (normal use):** the homelab draws no fonts; the client terminal does. Icons (eza, starship) and the
  powerline prompt need a Nerd Font on the client: IoskeleyMono Nerd Font in Herdr on PEngine, ligatures on.
- **Fonts installed on the homelab:**
  - JetBrainsMono Nerd Font **Mono** (all weights) in `~/.local/share/fonts/JetBrainsMonoNerd/` (used by foot).
    Not in the repo (binary); get it from the Nerd Fonts releases (`JetBrainsMono.zip`).
  - apt: `fonts-dejavu-core` (kmscon font), `fonts-symbola` (symbols / Claude Code glyphs), `fonts-thai-tlwg` (Thai).
- **Ligatures:** none on the homelab. kmscon and foot 1.16 don't do ligatures.
- **Laptop-screen console (as it is now):**
  - tty1: `kmsconvt@tty1` enabled, DejaVu Sans Mono 14, `xkb-layout=us`. Shows Thai and symbols; can't do italics
    (hence `tmux/tmux.conf` strips them and `cc` runs Claude inside tmux).
  - `console/profile` also has a block that runs `cage -- foot` (Catppuccin colours, JetBrainsMono Nerd Font Mono 12)
    when logging in on `/dev/tty1`. Because kmscon now owns tty1, a login there is on a pts, so this block
    doesn't fire at the moment.
  - Linux console font for plain getty: `console-setup` default (Fixed 8x16).
- **zsh plugins** (Oh My Zsh custom): `zsh-users/zsh-autosuggestions`, `zsh-users/zsh-syntax-highlighting`, cloned
  into `~/.oh-my-zsh/custom/plugins/`.
- **Herdr:** `herdr-core` 0.1.22 (the remote side Herdr uses) in `~/.local/bin/herdr-core`, with `hc` symlinked to it.
  Installed 2026-11-28 when the homelab was added in Herdr. It has no config file on this machine.
- **Rex:** `rex` from the Rex apt repo (preview channel), user `rex.socket` enabled. Claude Code has Rex's
  `SessionStart` hook (see `claude/settings.json`).
- **Shell basics:** login shell `/usr/bin/zsh`, locale `en_US.UTF-8`, timezone `Asia/Bangkok`.
- **Terminal packages from apt** (not Homebrew): `zsh`, `tmux` 3.4, `kmscon`, `cage`, `foot`, the three font packages above.
  `fastfetch` 2.71 is a standalone binary in `~/.local/bin`, not from brew or apt.
- **Login banner (motd):** Ubuntu's `00-header`, `10-help-text` and `50-motd-news` are switched off (not executable),
  so SSH login shows the netstatus banner and the fastfetch output.
- **gh:** alias `co` = `pr checkout`.
- **Known mess:** `~/.local/bin` is added to PATH twice in `zshrc` (once by hand, once by the Antigravity installer).
- **TERM fallback** in `zshrc`: if the client's `$TERM` (e.g. `xterm-ghostty`) is unknown here, it uses `xterm-256color`.

No install script for Linux yet; `install.ps1` only handles the Windows files.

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
