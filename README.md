# Personal Linux Dotfiles

A personal, modular dotfiles repository for my CachyOS + Hyprland desktop.

This repository preserves my desktop configuration, application settings, shell customisations, themes, and supporting assets. It uses Git for version control and GNU Stow to manage configuration symlinks.

The goal is to make my existing Linux desktop setup reproducible on a fresh CachyOS / Arch Linux installation.

---

## Quick Start & Automated Installation

### 1. Prerequisites

Before starting, make sure the fresh system has:

- CachyOS or Arch Linux
- An internet connection
- Git
- `sudo` privileges
- Access to this private GitHub repository
- An existing AUR helper (`yay` or `paru`)

The installer checks for these requirements. It does not configure GitHub authentication or install an AUR helper automatically.

### 2. Clone the repository

Clone it into your home directory:

```bash
git clone https://github.com/Naveen77qwerty/dotfiles.git ~/.dotfiles
```

If the repository is private, authenticate with GitHub before cloning.

### 3. Run the installer

```bash
cd ~/.dotfiles
./install.sh
```

Review the installation summary and confirm when prompted.

### 4. Restart your desktop session

After installation, log out and back in or reboot if necessary to load the restored desktop configuration.

---

## What the Installer Does

The `install.sh` script automates the following process:

1. **System checks**
   - Identifies CachyOS / Arch Linux.
   - Checks for Pacman, sudo, Git and the package lists.
   - Detects an existing `yay` or `paru` installation.
   - Verifies the required assets and Stow package directories.

2. **Package installation**
   - Installs official repository packages using Pacman.
   - Installs AUR packages using the detected AUR helper.
   - Installs `base-devel` for package building.

3. **Asset deployment**
   - Copies the Bibata Modern Ice cursor theme.
   - Copies the personal wallpapers.
   - Copies the Oxocarbon Noctalia community palette.
   - Leaves existing destination files untouched.

4. **Configuration activation**
   - Simulates GNU Stow operations to check for conflicts.
   - Activates all 18 configuration packages.
   - Stops if Stow encounters a conflict rather than automatically overwriting or adopting existing files.

The installer asks for confirmation before making changes. It does not automatically commit or push Git changes.

---

## Repository Structure

```text
.dotfiles/
├── install.sh
├── README.md
├── .gitignore
│
├── hyprland/       # Hyprland configuration and scripts
├── noctalia/       # Noctalia Shell configuration and settings
├── kitty/          # Kitty terminal configuration
├── fish/           # Fish shell configuration and functions
├── yazi/           # Yazi file manager configuration
├── fastfetch/      # System information display
├── hyprfm/         # HyprFM configuration
├── gtk/            # GTK appearance settings
├── qt/             # Qt appearance settings
├── uwsm/           # UWSM configuration
├── environment/    # Environment variables
├── btop/           # btop configuration
├── easyeffects/    # Audio effects configuration
├── obs/            # OBS Studio configuration
├── vlc/            # VLC configuration
├── micro/          # Micro editor configuration
├── spicetify/      # Spicetify configuration
├── vscode/         # VS Code user settings
│
├── assets/
│   ├── cursors/    # Bibata Modern Ice
│   ├── palettes/   # Noctalia community palettes
│   └── wallpaper/  # Personal wallpapers
│
├── packages/
│   ├── pacman.txt  # Official repository packages
│   ├── aur.txt     # AUR packages
│   └── manual.txt  # Manually deployed assets
│
└── scripts/        # Helper scripts
```

---

## Desktop Configuration

The repository contains 18 GNU Stow packages.

| Component | Configuration restored |
|---|---|
| Hyprland | Compositor settings, keybindings, window rules and scripts |
| Noctalia | Shell configuration and saved settings |
| Kitty | Terminal appearance and behaviour |
| Fish | Shell configuration and custom functions |
| Yazi | Terminal file manager |
| HyprFM | File manager settings |
| Fastfetch | System information display |
| GTK / Qt | Application appearance and themes |
| UWSM | Session environment |
| btop | System monitor |
| EasyEffects | Audio effects |
| OBS Studio | Profiles and scene configuration |
| VLC | Media player configuration |
| Micro | Text editor |
| Spicetify | Spotify customisation |
| VS Code | User settings and keybindings |

These configurations are stored inside the repository and linked into their normal locations using GNU Stow.

---

## Dependencies & Package Lists

The installer reads package names from the following files:

- `packages/pacman.txt` – Official Arch / CachyOS repository packages.
- `packages/aur.txt` – AUR packages.
- `packages/manual.txt` – Assets deployed separately from package managers.

### Official packages

The current list includes:

- **Desktop:** `cachyos-hypr-noctalia`, `hyprland`, `hyprpaper`, `hyprshot`, `noctalia-greeter`
- **Shell and terminal:** `fish`, `kitty`
- **File management:** `yazi`, `dolphin`
- **Appearance:** `nwg-look`, `qt6ct`
- **Utilities:** `uwsm`, `stow`, `btop`, `fastfetch`, `micro`
- **Applications:** `easyeffects`, `obs-studio`, `vlc`
- **Gaming:** `gamescope`

### AUR packages

- `hyprmod`
- `hypr-kdeconnect-fix-git`
- `spotify`
- `visual-studio-code-bin`
- `zen-browser-bin`
- `brave-origin-bin`

The package lists are maintained separately so they can be updated without modifying the installer.

---

## Assets & Manual Deployment

The `assets/` directory contains files that are not managed as ordinary Stow configuration packages.

The installer copies them to their expected locations:

| Asset | Destination |
|---|---|
| Bibata Modern Ice | `~/.local/share/icons/Bibata-Modern-Ice/` |
| Wallpapers | `~/Pictures/Wallpapers/` |
| Oxocarbon palette | `~/.local/state/noctalia/community-palettes/` |

Existing destination files are not overwritten. If an asset already exists, the installer leaves it untouched.

---

## GNU Stow & Configuration Management

GNU Stow creates symbolic links from the repository to the home directory.

To activate all configuration packages manually:

```bash
cd ~/.dotfiles

stow --target="$HOME" hyprland noctalia kitty fish yazi fastfetch hyprfm gtk qt uwsm environment btop easyeffects obs vlc micro spicetify vscode
```

To remove the managed symlinks:

```bash
stow -D --target="$HOME" hyprland noctalia kitty fish yazi fastfetch hyprfm gtk qt uwsm environment btop easyeffects obs vlc micro spicetify vscode
```

Changes made to managed configuration files are reflected directly in the repository.

---

## Machine-Specific Configuration

Some settings depend on the hardware or user account of the original system.

When deploying to another machine, review:

- Monitor names, resolutions, positions and refresh rates in Hyprland.
- Hardware-specific keyboard backlight and device paths.
- Absolute paths containing the original username, such as `/home/maverick`.
- Application-specific paths and external dependencies.

The repository preserves the original configuration rather than automatically rewriting hardware or application settings for a different machine.

---

## Secrets & Exclusions

Personal and temporary data is intentionally excluded.

Examples include:

- GitHub authentication and credentials.
- API tokens, private keys and passwords.
- Browser profiles and personal browsing data.
- Thunderbird profiles.
- Fish runtime variables.
- Application caches, logs and temporary files.
- Runtime locks and sockets.
- Personal avatar images.

The `.gitignore` excludes common temporary files and sensitive filenames. Review staged changes before committing to ensure no personal information is accidentally included.

---

## Git Workflow

Changes are tracked and synchronised with GitHub manually.

Review changes:

```bash
cd ~/.dotfiles

git status
git diff
```

Commit and push:

```bash
git add .
git commit -m "Update dotfiles"
git push
```

Retrieve updates:

```bash
git pull
```

No commits or pushes are performed automatically by the installer.

---

## Notes

- Designed for CachyOS / Arch Linux.
- The installer requires an existing AUR helper (`yay` or `paru`).
- Existing configuration conflicts are not automatically overwritten.
- Keep a backup of existing configurations before a fresh installation.
- Application runtime data and personal profiles are not backed up by this repository.
- The installer has passed Bash syntax validation, but a complete fresh-system installation test is still pending.
