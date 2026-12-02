
# Fastfetch

A customized [Fastfetch](https://github.com/fastfetch-cli/fastfetch) configuration for displaying system information directly in the terminal.

This configuration is maintained as part of my personal Linux dotfiles repository and managed using GNU Stow.

## Overview

Fastfetch is a fast system information tool that displays details about the operating system, hardware, desktop environment, and other system components.

This setup includes:

- **Custom configuration** — A personalized system information layout.
- **Terminal integration** — Designed to display system information in the terminal.
- **GNU Stow integration** — Configuration files are managed through the dotfiles repository.

## Preview

### 1. System information

<!-- IMAGE PLACEHOLDER 1: Add a screenshot showing the complete Fastfetch output here. -->

![Fastfetch system information](../assets/fastfetch/fastfetch-info.png)

### 2. Appearance and layout

<!-- IMAGE PLACEHOLDER 2: Add a screenshot highlighting the logo, colors, and information layout here. -->

![Fastfetch appearance](../assets/fastfetch/kitty-fastfetch-layout.png)

## Repository structure

```text
fastfetch/
└── .config/
    └── fastfetch/
        └── config.jsonc
```

The configuration file is deployed to:

| Repository file                              | Destination                          |
| -------------------------------------------- | ------------------------------------ |
| `fastfetch/.config/fastfetch/config.jsonc` | `~/.config/fastfetch/config.jsonc` |

## Installation

### Prerequisites

- Fastfetch
- Git
- GNU Stow

If Fastfetch is not installed:

```bash
sudo pacman -S fastfetch
```

### Deploy the configuration

Clone the dotfiles repository if you haven't already:

```bash
git clone https://github.com/Naveen77qwerty/dotfiles.git ~/.dotfiles
```

Navigate to the repository:

```bash
cd ~/.dotfiles
```

Deploy the Fastfetch configuration using GNU Stow:

```bash
stow --target="$HOME" fastfetch
```

This creates the required symbolic link under `~/.config/fastfetch/`.

### Launch

Run Fastfetch directly:

```bash
fastfetch
```

To display system information automatically whenever a new interactive Fish terminal session starts, Fastfetch can also be invoked from the Fish configuration.

## Updating the configuration

The configuration is maintained directly in the dotfiles repository.

To customize the output:

1. Edit `fastfetch/.config/fastfetch/config.jsonc`.
2. Save your changes.
3. Run `fastfetch` again to preview the updated output.

No separate copying step is required after the Stow links have been created.

## Removing the configuration

To remove the symbolic link created by GNU Stow:

```bash
cd ~/.dotfiles
stow --delete --target="$HOME" fastfetch
```

This removes the link, not the configuration file stored in the repository.

## Notes

- The configuration uses Fastfetch's JSONC configuration format.
- Some displayed hardware or software information may differ between systems.
- The configuration is intended for Linux systems with Fastfetch installed.
- Existing configuration files may cause Stow conflicts. Resolve those before deployment; Stow does not automatically overwrite existing files.
- The screenshots are maintained separately under `assets/screenshots/fastfetch/`.
