
#!/usr/bin/env bash

set -Eeuo pipefail

# --------------------------------------------------
# Dotfiles installer
# CachyOS / Arch Linux
# --------------------------------------------------

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="$HOME"

PACMAN_LIST="$REPO_DIR/packages/pacman.txt"
AUR_LIST="$REPO_DIR/packages/aur.txt"

STOW_PACKAGES=(
    hyprland
    noctalia
    kitty
    fish
    yazi
    fastfetch
    hyprfm
    gtk
    qt
    uwsm
    environment
    btop
    easyeffects
    obs
    vlc
    micro
    spicetify
    vscode
)

# --------------------------------------------------
# Helpers
# --------------------------------------------------

info() {
    printf '\n[INFO] %s\n' "$1"
}

warn() {
    printf '\n[WARN] %s\n' "$1"
}

die() {
    printf '\n[ERROR] %s\n' "$1" >&2
    exit 1
}

copy_if_missing() {
    local source="$1"
    local destination="$2"

    if [[ -e "$destination" || -L "$destination" ]]; then
        warn "Already exists; leaving untouched: $destination"
        return
    fi

    mkdir -p "$(dirname "$destination")"
    cp -a -- "$source" "$destination"
    info "Installed: $destination"
}

# --------------------------------------------------
# Preflight checks
# --------------------------------------------------

[[ -f /etc/os-release ]] || die "Cannot identify the operating system."
source /etc/os-release

if [[ "${ID:-}" != "cachyos" &&
      "${ID:-}" != "arch" &&
      " ${ID_LIKE:-} " != *" arch "* ]]; then
    die "This installer supports CachyOS / Arch Linux only."
fi

command -v pacman >/dev/null || die "pacman is unavailable."
command -v sudo >/dev/null || die "sudo is unavailable."
command -v git >/dev/null || die "Git is required."

[[ -f "$PACMAN_LIST" ]] || die "Missing packages/pacman.txt."
[[ -f "$AUR_LIST" ]] || die "Missing packages/aur.txt."

# Read package lists, ignoring blank lines and comments.
mapfile -t PACMAN_PACKAGES < <(
    sed 's/[[:space:]]*#.*$//' "$PACMAN_LIST" |
    awk 'NF { print $1 }'
)

mapfile -t AUR_PACKAGES < <(
    sed 's/[[:space:]]*#.*$//' "$AUR_LIST" |
    awk 'NF { print $1 }'
)

# Detect an existing AUR helper.
AUR_HELPER=""

if command -v yay >/dev/null; then
    AUR_HELPER="yay"
elif command -v paru >/dev/null; then
    AUR_HELPER="paru"
fi

if ((${#AUR_PACKAGES[@]} > 0)) && [[ -z "$AUR_HELPER" ]]; then
    die "No AUR helper found. Install yay or paru before running this script."
fi
# Verify manual asset sources.
REQUIRED_ASSETS=(
    "$REPO_DIR/assets/cursors/Bibata-Modern-Ice"
    "$REPO_DIR/assets/palettes/Oxocarbon.json"
    "$REPO_DIR/assets/wallpaper/city_scape(1).jpg"
    "$REPO_DIR/assets/wallpaper/evencity_1.jpg"
)

for asset in "${REQUIRED_ASSETS[@]}"; do
    [[ -e "$asset" ]] || die "Missing required asset: $asset"
done
# Verify Stow package directories.
for package in "${STOW_PACKAGES[@]}"; do
    [[ -d "$REPO_DIR/$package" ]] ||
        die "Missing Stow package directory: $package"
done

# --------------------------------------------------
# Confirmation
# --------------------------------------------------

printf '\n'
printf '%s\n' "======================================"
printf '%s\n' "       DOTFILES INSTALLER"
printf '%s\n' "======================================"
printf 'Repository: %s\n' "$REPO_DIR"
printf 'Official packages: %s\n' "${#PACMAN_PACKAGES[@]}"
printf 'AUR packages: %s\n' "${#AUR_PACKAGES[@]}"
printf 'AUR helper: %s\n' "${AUR_HELPER:-none}"
printf 'Stow packages: %s\n' "${#STOW_PACKAGES[@]}"
printf '\n'

printf '%s\n' "This will install packages, deploy missing assets,"
printf '%s\n' "and activate your configuration symlinks."
printf '%s\n' "Existing assets will not be overwritten."
printf '\n'

read -r -p "Continue? [y/N] " answer

[[ "${answer,,}" == "y" || "${answer,,}" == "yes" ]] ||
    exit 0

# --------------------------------------------------
# Install packages
# --------------------------------------------------

info "Requesting sudo authentication..."
sudo -v

info "Installing official packages..."

sudo pacman -S --needed -- base-devel "${PACMAN_PACKAGES[@]}"

if ((${#AUR_PACKAGES[@]} > 0)); then
    info "Installing AUR packages using $AUR_HELPER..."

    "$AUR_HELPER" -S --needed "${AUR_PACKAGES[@]}"
fi

command -v stow >/dev/null ||
    die "GNU Stow is not available after package installation."
# --------------------------------------------------
# Check Stow conflicts before making changes
# --------------------------------------------------

info "Checking for Stow conflicts..."

cd "$REPO_DIR"

if ! stow --simulate --target="$HOME_DIR" "${STOW_PACKAGES[@]}"; then
    die "Stow preflight failed. Resolve conflicts before continuing."
fi
# --------------------------------------------------
# Deploy manual assets
# --------------------------------------------------

info "Deploying manual assets..."

# Cursor theme
copy_if_missing \
    "$REPO_DIR/assets/cursors/Bibata-Modern-Ice" \
    "$HOME_DIR/.local/share/icons/Bibata-Modern-Ice"

# Wallpapers
copy_if_missing \
    "$REPO_DIR/assets/wallpaper/city_scape(1).jpg" \
    "$HOME_DIR/Pictures/Wallpapers/city_scape(1).jpg"

copy_if_missing \
    "$REPO_DIR/assets/wallpaper/evencity_1.jpg" \
    "$HOME_DIR/Pictures/Wallpapers/evencity_1.jpg"

# Noctalia community palette
copy_if_missing \
    "$REPO_DIR/assets/palettes/Oxocarbon.json" \
    "$HOME_DIR/.local/state/noctalia/community-palettes/Oxocarbon.json"

# --------------------------------------------------
# Activate configurations
# --------------------------------------------------

info "Activating configurations with GNU Stow..."

cd "$REPO_DIR"

if ! stow --target="$HOME_DIR" "${STOW_PACKAGES[@]}"; then
    die "Stow encountered a conflict. Resolve it and rerun the installer."
fi

# --------------------------------------------------
# Complete
# --------------------------------------------------

printf '\n'
printf '%s\n' "======================================"
printf '%s\n' "       INSTALLATION COMPLETE"
printf '%s\n' "======================================"
printf '\n'
printf '%s\n' "Your packages, assets and configurations have been processed."
printf '%s\n' "Some changes may require logging out or restarting applications."
printf '\n'
printf '%s\n' "No Git commits or pushes were performed."
