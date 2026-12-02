
# Spicetify

A customized [Spicetify](https://spicetify.app/) setup for personalizing the Spotify desktop application on Linux.

This configuration is maintained as part of my personal Linux dotfiles repository and managed using GNU Stow.

## Overview

Spicetify is a command-line tool that allows customization of the Spotify desktop application's appearance and functionality.

This setup maintains custom Spotify themes, extensions, and application resources directly in the dotfiles repository.

### Highlights

- **Custom Spotify appearance** — Personalized interface and styling.
- **Custom themes** — Theme files maintained in the repository.
- **Extensions** — Additional Spotify functionality through Spicetify extensions.
- **Custom application resources** — Modified Spotify application assets and components.
- **GNU Stow integration** — Spicetify-related configuration files are maintained in the dotfiles repository.

## Preview

### 1. Customized Spotify interface

<!-- IMAGE PLACEHOLDER 1: Add a screenshot of the customized Spotify application here. -->

![Customized Spotify interface](../assets/spicetify/spicetify-overview.png)

### 2. Theme and customization

<!-- IMAGE PLACEHOLDER 2: Add a screenshot highlighting the theme, sidebar, player, or custom interface elements here. -->

![Spicetify theme](../assets/spicetify/spicetify-theme.png)

## Repository structure

The Spicetify package maintains the configuration and customization files used by the Spotify application.

```text
spicetify/
└── [Spicetify configuration, themes, extensions, and custom resources]
```

The package is deployed through GNU Stow according to the directory structure inside the repository.

## Installation

### Prerequisites

- Spotify desktop application
- Spicetify CLI
- Git
- GNU Stow

Spotify and Spicetify are maintained separately from the official desktop package list where applicable.

### Deploy the configuration

Clone the dotfiles repository if you haven't already:

```bash
git clone https://github.com/Naveen77qwerty/dotfiles.git ~/.dotfiles
```

Navigate to the repository:

```bash
cd ~/.dotfiles
```

Deploy the Spicetify configuration using GNU Stow:

```bash
stow --target="$HOME" spicetify
```

This creates the symbolic links defined by the Spicetify Stow package.

### Apply the customization

After deploying the configuration, apply the Spicetify changes:

```bash
spicetify apply
```

If this is a fresh installation, ensure Spotify and Spicetify are installed and configured correctly before applying customizations.

## Updating the configuration

The customization files are maintained directly in the dotfiles repository.

1. Navigate to `~/.dotfiles/spicetify/`.
2. Modify the relevant theme, extension, or configuration files.
3. Save your changes.
4. Apply the updated customization:

```bash
spicetify apply
```

Restart Spotify if any changes are not reflected immediately.

## Removing the configuration

To remove the symbolic links created by GNU Stow:

```bash
cd ~/.dotfiles
stow --delete --target="$HOME" spicetify
```

This removes the links, not the files stored in the repository.

**Note:** Removing the Stow links does not automatically restore Spotify's original application resources. Spicetify changes may need to be reverted separately.

## Important notes

- Spotify must be installed before Spicetify can modify it.
- Spicetify compatibility can vary across Spotify application updates.
- Spotify updates may require Spicetify to be reapplied.
- Custom themes and extensions may require separate dependencies.
- Some configuration paths may be specific to the original machine and user account.
- Existing configuration files may cause Stow conflicts. Resolve those before deployment; Stow does not automatically overwrite existing files.
- Screenshots are maintained separately under `assets/screenshots/spicetify/`.
