# btop

A customized [btop](https://github.com/aristocratos/btop) system resource monitor configuration, integrated with the Noctalia desktop theme.

This configuration is maintained as part of my personal Linux dotfiles repository and managed using GNU Stow.

## Overview

[btop](https://github.com/aristocratos/btop) is a terminal-based resource monitor that provides a real-time overview of system activity.

This setup includes:

- **btop configuration** — Personal application settings stored in `btop.conf`.
- **Noctalia theme** — A custom btop color theme stored in `noctalia.theme`.
- **GNU Stow integration** — Configuration files are managed through the dotfiles repository.

## Preview

### 1. Main interface

<!-- IMAGE PLACEHOLDER 1: Add a screenshot of the main btop interface here. -->

<p align="center">
  <img src="../assets/btop/btop-overview.png" alt="btop main interface">
</p>

### 2. Theme and appearance

<!-- IMAGE PLACEHOLDER 2: Add a screenshot highlighting the Noctalia theme and interface appearance here. -->

<p align="center">
  <img src="../assets/btop/btop-theme.png" alt="btop Noctalia theme">
</p>
## Repository structure

```text
btop/
└── .config/
    └── btop/
        ├── btop.conf
        └── themes/
            └── noctalia.theme
```

The configuration files are deployed to:

| Repository file | Destination |
|---|---|
| `btop/.config/btop/btop.conf` | `~/.config/btop/btop.conf` |
| `btop/.config/btop/themes/noctalia.theme` | `~/.config/btop/themes/noctalia.theme` |

## Installation

### Prerequisites

- btop
- Git
- GNU Stow

If btop is not installed:

```bash
sudo pacman -S btop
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

Deploy the btop configuration using GNU Stow:

```bash
stow --target="$HOME" btop
```

This creates the required symbolic links under `~/.config/btop/`.

### Launch

```bash
btop
```

## Updating the configuration

The configuration is maintained directly in the dotfiles repository.

To apply changes:

1. Edit the relevant file inside `~/.dotfiles/btop/`.
2. Restart btop to load the updated settings or theme.

No separate installation or copying step is required after the Stow links have been created.

## Removing the configuration

To remove the symbolic links created by GNU Stow:

```bash
cd ~/.dotfiles
stow --delete --target="$HOME" btop
```

This removes the links, not the files stored in the repository.

## Notes

- The configuration is intended for Linux systems using btop.
- The `noctalia.theme` file is included in the repository and should be available after deployment.
- Existing configuration files may cause Stow conflicts. Resolve those before deploying; Stow does not automatically overwrite existing files.
- The screenshots in this README are illustrative references to the actual configuration and are maintained separately under `assets/screenshots/btop/`.

