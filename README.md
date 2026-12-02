# Dotfiles

Personal configuration repository for my CachyOS + Hyprland desktop.

Managed using Git and GNU Stow.

## Repository structure

- `hyprland/` – Hyprland configuration and scripts
- `noctalia/` – Noctalia Shell configuration and settings
- `kitty/` – Terminal configuration
- `fish/` – Fish shell configuration and functions
- `yazi/` – File manager configuration
- `hyprfm/` – HyprFM configuration
- `fastfetch/` – System information display
- `gtk/` – GTK appearance settings
- `qt/` – Qt appearance settings
- `uwsm/` – UWSM configuration
- `environment/` – Environment variables
- `btop/` – btop configuration
- `easyeffects/` – Audio effects configuration
- `obs/` – OBS Studio configuration
- `vlc/` – VLC configuration
- `micro/` – Micro editor configuration
- `spicetify/` – Spicetify configuration
- `vscode/` – VS Code user settings
- `assets/` – Wallpapers, cursors and palettes
- `packages/` – Package installation lists
- `scripts/` – Helper scripts

## Requirements

- CachyOS / Arch Linux
- Git
- GNU Stow
- An AUR helper (`yay` or `paru`) for AUR packages

## Installation

A fresh-system installation script (`install.sh`) will handle package installation, asset deployment and configuration setup.

For now, configurations can be linked manually using GNU Stow.

## Configuration management

GNU Stow manages symlinks from this repository to the home directory.

To activate all configuration packages:

```fish
cd ~/.dotfiles

stow --target="$HOME" hyprland noctalia kitty fish yazi fastfetch hyprfm gtk qt uwsm environment btop easyeffects obs vlc micro spicetify vscode
```

To remove the symlinks:

```fish
stow -D --target="$HOME" hyprland noctalia kitty fish yazi fastfetch hyprfm gtk qt uwsm environment btop easyeffects obs vlc micro spicetify vscode
```

Changes made to managed configuration files are reflected directly in this repository.

## Package lists

- `packages/pacman.txt` – Official repository packages
- `packages/aur.txt` – AUR packages
- `packages/manual.txt` – Assets requiring manual deployment

## Git workflow

Changes are committed and pushed manually.

```fish
cd ~/.dotfiles

git status
git add .
git commit -m "Update dotfiles"
git push
```

To retrieve updates:

```fish
git pull
```

## Notes

- Application runtime data, caches, credentials and personal profiles are intentionally excluded.
- Hardware-specific configuration is preserved where required.
- Review configuration changes before committing or pushing them.
