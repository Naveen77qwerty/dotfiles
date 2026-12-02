
# Noctalia Shell

A customized [Noctalia Shell](https://github.com/noctalia-dev/noctalia-shell) configuration for my CachyOS and Hyprland desktop environment.

This configuration is maintained as part of my personal Linux dotfiles repository and managed using GNU Stow.

## Overview

Noctalia is the primary desktop shell used in this setup. It provides the graphical interface and desktop utilities that complement the Hyprland compositor.

The configuration focuses on a consistent visual experience, practical desktop controls, and integration with the rest of the system.

### Highlights

- **Custom desktop appearance** — Personalized shell styling and visual settings.
- **Community color palette** — Uses the Oxocarbon community palette.
- **Desktop widgets and controls** — Configured shell components for everyday desktop interaction.
- **Hyprland integration** — Designed to work alongside the Hyprland compositor.
- **Wallpaper integration** — Uses the wallpapers included in the dotfiles assets.
- **GNU Stow integration** — Configuration files are maintained in the repository and deployed through symbolic links.

## Preview

### 1. Desktop shell

<!-- IMAGE PLACEHOLDER 1: Add a screenshot showing the Noctalia shell on the desktop, including the panel or bar. -->

![Noctalia desktop shell](../assets/noctalia/noctalia-desktop-shell.png)

### 2. Quick settings and widgets

<!-- IMAGE PLACEHOLDER 2: Add a screenshot showing Noctalia's quick settings, widgets, or another customized shell interface. -->

![Noctalia widgets and quick settings](../assets/noctalia/noctalia-widgets.png)

### 3. Desktop Environment Runthrough

![Noctalia Dekstop Environment](../assets/noctalia/desktop-env-runthrough.gif)

## Repository structure

The Noctalia configuration is maintained in its own Stow package.

```text
noctalia/
└── [Noctalia configuration and settings files]
```

The package is deployed through GNU Stow. The community palette and wallpaper assets are handled separately by the dotfiles installer.

### Included assets

| Asset                 | Purpose                          | Installation destination                        |
| --------------------- | -------------------------------- | ----------------------------------------------- |
| Oxocarbon palette     | Noctalia community color palette | `~/.local/state/noctalia/community-palettes/` |
| `city_scape(1).jpg` | Desktop wallpaper                | `~/Pictures/Wallpapers/`                      |
| `evencity_1.jpg`    | Desktop wallpaper                | `~/Pictures/Wallpapers/`                      |

The installer copies these assets only when the destination files do not already exist.

## Installation

### Prerequisites

- CachyOS or Arch Linux
- Noctalia Shell
- Hyprland
- Git
- GNU Stow

The Noctalia desktop package is included in the repository's official package list.

### Deploy the configuration

Clone the dotfiles repository if you haven't already:

```bash
git clone https://github.com/Naveen77qwerty/dotfiles.git ~/.dotfiles
```

Navigate to the repository:

```bash
cd ~/.dotfiles
```

Deploy the Noctalia configuration using GNU Stow:

```bash
stow --target="$HOME" noctalia
```

This creates the symbolic links defined by the Noctalia Stow package.

### Install the additional assets

If you are using the main dotfiles installer, the palette and wallpapers are deployed automatically:

```bash
./install.sh
```

The installer checks for existing assets and leaves them untouched rather than overwriting them.

## Customization

Noctalia provides several areas that can be customized to change the desktop experience.

| Area                 | Purpose                              |
| -------------------- | ------------------------------------ |
| Appearance           | Shell styling and visual preferences |
| Color palette        | Community color scheme               |
| Widgets              | Desktop widgets and shell components |
| Quick settings       | Frequently used desktop controls     |
| Wallpaper            | Desktop background selection         |
| Hyprland integration | Interaction with the compositor      |

The actual configuration files and settings are maintained in the repository.

## Updating the configuration

The configuration is maintained directly in the dotfiles repository.

1. Navigate to `~/.dotfiles/noctalia/`.
2. Edit the relevant configuration files.
3. Save your changes.
4. Restart or reload the relevant Noctalia components if necessary.

No separate copying step is required for files managed by GNU Stow.

For manually deployed assets, update the corresponding files under `assets/` and deploy them separately when needed.

## Removing the configuration

To remove the symbolic links created by GNU Stow:

```bash
cd ~/.dotfiles
stow --delete --target="$HOME" noctalia
```

This removes the links, not the configuration files stored in the repository.

It does not automatically remove manually deployed wallpapers or community palettes.

## Important notes

- This configuration is designed primarily for CachyOS and Arch Linux with Hyprland.
- Noctalia Shell and Hyprland are separate components; deploying the Noctalia configuration does not install the compositor.
- The Oxocarbon palette and wallpaper files are stored separately under `assets/`.
- The installer does not overwrite existing palette or wallpaper files.
- Some settings may reference machine-specific paths. Review those paths before deploying on another system or under a different username.
- Existing configuration files may cause Stow conflicts. Resolve those before deployment; Stow does not automatically overwrite existing files.
- Screenshots are maintained separately under `assets/screenshots/noctalia/`.
