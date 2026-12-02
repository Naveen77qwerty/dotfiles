
# Hyprland

A customized and modular [Hyprland](https://github.com/hyprwm/Hyprland) configuration for my CachyOS Linux desktop environment.

This configuration is maintained as part of my personal Linux dotfiles repository and managed using GNU Stow.

## Overview

[Hyprland](https://github.com/hyprwm/Hyprland) is a dynamic tiling Wayland compositor that serves as the foundation of this desktop setup.

The configuration is organized into separate modules to keep settings manageable, reusable, and easier to maintain.

### Highlights

- **Modular configuration** — Organized Lua-based configuration instead of keeping everything in one file.
- **Window management** — Custom window rules, workspace behavior, and window layouts.
- **Keyboard shortcuts** — Personalized keybindings and desktop controls.
- **Monitor configuration** — Display settings tailored to the current hardware.
- **Custom scripts** — Helper scripts for desktop actions and workflows.
- **Noctalia integration** — Designed to work alongside the Noctalia Shell desktop environment.
- **UWSM integration** — Session management through Universal Wayland Session Manager.
- **GNU Stow integration** — Configuration files are maintained in the dotfiles repository and deployed through symbolic links.

## Preview

### 1. Desktop overview

<!-- IMAGE PLACEHOLDER 1: Add a screenshot showing the overall Hyprland desktop environment here. -->

![Hyprland desktop overview](../assets/hyprland/hyprland-overview.png)

### 2. Window management and appearance

<!-- IMAGE PLACEHOLDER 2: Add a screenshot showing Hyprland window layouts, workspaces, or desktop customization here. -->

![Hyprland window management](../assets/hyprland/hyprland-window-management.png)

## Repository structure

The Hyprland configuration is maintained as a modular configuration package.

```text
hyprland/
└── .config/
    └── hypr/
        ├── [Main configuration]
        ├── [Lua configuration modules]
        ├── [Custom scripts]
        └── [Additional configuration files]
```

The configuration is deployed to:

| Repository path            | Destination         |
| -------------------------- | ------------------- |
| `hyprland/.config/hypr/` | `~/.config/hypr/` |

The configuration also contains the Hyprmod profile and related configuration files.

## Installation

### Prerequisites

- CachyOS or Arch Linux
- Hyprland
- Git
- GNU Stow
- Required desktop components and dependencies

The main desktop package list is maintained separately in `packages/pacman.txt` and `packages/aur.txt`.

Some components, such as Hyprmod, are distributed through the AUR.

### Deploy the configuration

Clone the dotfiles repository if you haven't already:

```bash
git clone https://github.com/Naveen77qwerty/dotfiles.git ~/.dotfiles
```

Navigate to the repository:

```bash
cd ~/.dotfiles
```

Deploy the Hyprland configuration using GNU Stow:

```bash
stow --target="$HOME" hyprland
```

This creates the required symbolic links under `~/.config/hypr/`.

### Start or reload Hyprland

For an existing Hyprland session, reload the configuration:

```bash
hyprctl reload
```

For a fresh installation, start the desktop using the configured login/session manager.

## Configuration and customization

The configuration is divided into modules to make individual settings easier to locate and maintain.

When modifying the setup, the following areas are worth checking:

| Area               | Purpose                                                 |
| ------------------ | ------------------------------------------------------- |
| Main configuration | Loads and organizes the configuration modules           |
| Lua modules        | Defines desktop behavior and settings                   |
| Keybindings        | Keyboard shortcuts and actions                          |
| Window rules       | Controls how applications behave when opened            |
| Workspaces         | Workspace organization and behavior                     |
| Monitors           | Display resolution, refresh rate, position, and scaling |
| Scripts            | Custom desktop actions and automation                   |
| Hyprmod            | Additional Hyprland profile and configuration           |

The exact module organization is maintained in the repository itself.

## Hardware-specific configuration

Some settings are tailored to the hardware used by this setup.

In particular:

- Monitor resolution, refresh rate, position, and scaling are configured for the current display arrangement.
- External monitor behavior may differ on another system.
- Device-specific paths, such as keyboard backlight controls, may need adjustment.
- Hardware-dependent settings should be reviewed before deploying the configuration on another machine.

The configuration is not intended to automatically detect and configure every possible hardware combination.

## Updating the configuration

All configuration files are maintained directly inside the dotfiles repository.

To make changes:

1. Navigate to the relevant files under `~/.dotfiles/hyprland/`.
2. Edit the required configuration or Lua module.
3. Save the changes.
4. Reload Hyprland:

```bash
hyprctl reload
```

No separate copying step is required after the Stow links have been created.

## Removing the configuration

To remove the symbolic links created by GNU Stow:

```bash
cd ~/.dotfiles
stow --delete --target="$HOME" hyprland
```

This removes the symbolic links, not the configuration files stored in the repository.

**Note:** Removing the configuration from an active Hyprland session does not automatically restore a previous desktop configuration.

## Important notes

- This configuration is primarily designed for CachyOS and Arch Linux.
- The setup uses a modular Lua-based configuration structure.
- Noctalia and other desktop components are managed separately in their respective dotfiles packages.
- Package installation and configuration deployment are separate operations.
- Hardware-specific monitor and device settings may require modification on other systems.
- Existing configuration files may cause Stow conflicts. Resolve those before deployment; Stow does not automatically overwrite existing files.
- Review the configuration before deploying it on a different machine.
- Screenshots are maintained separately under `assets/screenshots/hyprland/`.
