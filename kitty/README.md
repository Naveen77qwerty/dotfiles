
# Kitty

A customized [Kitty](https://github.com/kovidgoyal/kitty) terminal configuration designed to complement my CachyOS and Hyprland desktop environment.

This configuration is maintained as part of my personal Linux dotfiles repository and managed using GNU Stow.

## Overview

Kitty is the primary terminal emulator used in this desktop setup.

The configuration focuses on a clean appearance, readability, and consistency with the rest of the desktop.

### Highlights

- **JetBrains Mono NL** — Configured as the terminal font.
- **Transparency** — Window background opacity customized for a translucent appearance.
- **Catppuccin-Mocha** — Terminal color scheme.
- **Noctalia integration** — Includes the Noctalia-generated Kitty theme configuration.
- **Cursor effects** — Custom cursor trail settings.
- **Window spacing** — Customized terminal window padding.
- **GNU Stow integration** — Configuration files are managed through the dotfiles repository.

## Preview

<!-- IMAGE PLACEHOLDER: Add a screenshot showing the Kitty terminal, font, theme, and transparency here. -->

![Kitty terminal](../assets/fastfetch/kitty-fastfetch-layout.png)

## Repository structure

```text
kitty/
└── .config/
    └── kitty/
        ├── kitty.conf
        ├── current-theme.conf
        └── themes/
            └── noctalia.conf
```

The configuration is deployed to:

| Repository file          | Destination          |
| ------------------------ | -------------------- |
| `kitty/.config/kitty/` | `~/.config/kitty/` |

## Installation

### Prerequisites

- Kitty
- Git
- GNU Stow

If Kitty is not installed:

```bash
sudo pacman -S kitty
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

Deploy the Kitty configuration using GNU Stow:

```bash
stow --target="$HOME" kitty
```

This creates the required symbolic links under `~/.config/kitty/`.

### Launch

```bash
kitty
```

## Updating the configuration

The configuration is maintained directly in the dotfiles repository.

1. Edit the relevant files inside `~/.dotfiles/kitty/`.
2. Save your changes.
3. Restart Kitty or reload its configuration.

To reload the configuration in an existing Kitty window, use:

```text
Ctrl + Shift + F5
```

## Removing the configuration

To remove the symbolic links created by GNU Stow:

```bash
cd ~/.dotfiles
stow --delete --target="$HOME" kitty
```

This removes the links, not the configuration files stored in the repository.

## Notes

- The configuration uses JetBrains Mono NL and a customized Kitty appearance.
- The setup includes a Noctalia theme configuration.
- Font availability may vary across systems. Install the required font separately if it is not already present.
- Existing configuration files may cause Stow conflicts. Resolve those before deployment; Stow does not automatically overwrite existing files.
- Screenshots are maintained separately under `assets/screenshots/kitty/`.
