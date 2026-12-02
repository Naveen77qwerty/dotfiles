
# HyprFM

A customized HyprFM configuration integrated into my CachyOS and Hyprland desktop environment.

This configuration is maintained as part of my personal Linux dotfiles repository and managed using GNU Stow.

## Overview

HyprFM is the file manager used in this desktop setup.

This configuration focuses on maintaining a consistent appearance with the rest of the desktop while keeping the file manager practical and lightweight.

Highlights include:

- **Catppuccin-Mocha theme** — Consistent colors and appearance.
- **Custom icon configuration** — Uses the configured icon setup rather than relying on built-in icons.
- **Desktop integration** — Configured for use within the Hyprland environment.
- **GNU Stow integration** — Configuration files are managed through the dotfiles repository.

## Preview

![HyprFM main interface](../assets/hyprfm/hyprfm-overview.png)

## Repository structure

```text
hyprfm/
└── .config/
    └── hyprfm/
        └── [HyprFM configuration files]
```

The configuration directory is deployed to:

| Repository path            | Destination           |
| -------------------------- | --------------------- |
| `hyprfm/.config/hyprfm/` | `~/.config/hyprfm/` |

## Installation

### Prerequisites

- HyprFM
- Git
- GNU Stow

### Deploy the configuration

Clone the dotfiles repository if you haven't already:

```bash
git clone https://github.com/Naveen77qwerty/dotfiles.git ~/.dotfiles
```

Navigate to the repository:

```bash
cd ~/.dotfiles
```

Deploy the HyprFM configuration using GNU Stow:

```bash
stow --target="$HOME" hyprfm
```

This creates the required symbolic links under `~/.config/hyprfm/`.

### Launch

Launch HyprFM using the application launcher or your configured terminal command.

## Updating the configuration

The configuration is maintained directly in the dotfiles repository.

1. Navigate to the relevant files inside `~/.dotfiles/hyprfm/`.
2. Make the required changes.
3. Restart HyprFM or reload the relevant configuration if supported.

No separate copying step is required after the Stow links have been created.

## Removing the configuration

To remove the symbolic links created by GNU Stow:

```bash
cd ~/.dotfiles
stow --delete --target="$HOME" hyprfm
```

This removes the links, not the configuration files stored in the repository.

## Notes

- The configuration is designed for use with the Hyprland desktop environment.
- The configured appearance uses Catppuccin-Mocha.
- Built-in icons are disabled in favor of the configured icon setup.
- Appearance and behavior may vary depending on the installed HyprFM version and available system dependencies.
- Existing configuration files may cause Stow conflicts. Resolve those before deployment; Stow does not automatically overwrite existing files.
- Screenshots are maintained separately under `assets/screenshots/hyprfm/`.
