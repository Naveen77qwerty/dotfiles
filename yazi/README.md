
# Yazi

A customized [Yazi](https://github.com/sxyazi/yazi) terminal file manager configuration for my CachyOS and Hyprland desktop environment.

This configuration is maintained as part of my personal Linux dotfiles repository and managed using GNU Stow.

## Overview

Yazi is a terminal-based file manager written in Rust. It provides fast file navigation, previews, and file operations through an interactive terminal interface.

This setup focuses on a clean appearance, useful previews, and integration with the rest of my terminal environment.

### Highlights

- **Catppuccin-Mocha appearance** — Customized colors and visual styling.
- **Custom icon configuration** — Personalized file and directory icons.
- **File previews** — Preview support for images, videos, and text files.
- **Terminal integration** — Designed to work with Kitty.
- **Custom configuration** — Personal settings maintained through Yazi's configuration files.
- **GNU Stow integration** — Configuration files are managed through the dotfiles repository.

## Preview

### 1. Image previews

<!-- IMAGE PLACEHOLDER: Add a screenshot showing image previews in Yazi here. -->

![Yazi image preview](../assets/yazi/yazi-images.png)

### 2. Video previews

<!-- IMAGE PLACEHOLDER: Add a screenshot showing video file previews in Yazi here. -->

![Yazi video preview](../assets/yazi/yazi-video.png)

### 3. Text/Docs file previews

<!-- IMAGE PLACEHOLDER: Add a screenshot showing text file previews in Yazi here. -->

![Yazi text preview](../assets/yazi/yazi-text.png)

## Repository structure

```text
yazi/
└── .config/
    └── yazi/
        ├── package.toml
        └── theme.toml
```

The configuration is deployed to:

| Repository file        | Destination         |
| ---------------------- | ------------------- |
| `yazi/.config/yazi/` | `~/.config/yazi/` |

## Installation

### Prerequisites

- Yazi
- Git
- GNU Stow
- Kitty or another compatible terminal emulator

Install Yazi if it is not already available:

```bash
sudo pacman -S yazi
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

Deploy the Yazi configuration using GNU Stow:

```bash
stow --target="$HOME" yazi
```

This creates the required symbolic links under `~/.config/yazi/`.

### Launch

Launch Yazi using:

```bash
yazi
```

Alternatively, use the `ya` command:

```bash
ya
```

## File preview support

Yazi relies on external tools for certain preview formats. The availability of previews depends on the installed dependencies and terminal capabilities.

| Preview type  | Notes                                                                      |
| ------------- | -------------------------------------------------------------------------- |
| Images        | Requires a compatible terminal image protocol and supporting preview tools |
| Videos        | Video thumbnails or previews may require additional utilities              |
| Text files    | Uses terminal-based text rendering                                         |
| Other formats | Preview support depends on available plugins and external tools            |

For the best experience, install the required preview dependencies for your system and terminal.

## Updating the configuration

The configuration is maintained directly in the dotfiles repository.

1. Navigate to `~/.dotfiles/yazi/`.
2. Edit `package.toml` or `theme.toml`.
3. Save your changes.
4. Restart Yazi to inspect the updated configuration.

No separate copying step is required after the Stow links have been created.

## Removing the configuration

To remove the symbolic links created by GNU Stow:

```bash
cd ~/.dotfiles
stow --delete --target="$HOME" yazi
```

This removes the links, not the configuration files stored in the repository.

## Important notes

- The configuration uses Yazi's TOML-based configuration format.
- The appearance is customized around Catppuccin-Mocha.
- Some preview features depend on external packages and terminal capabilities.
- Kitty is the primary terminal used in this setup.
- Existing configuration files may cause Stow conflicts. Resolve those before deployment; Stow does not automatically overwrite existing files.
- Screenshots are maintained separately under `assets/screenshots/yazi/`.
