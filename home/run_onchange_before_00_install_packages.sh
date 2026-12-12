#!/bin/bash

printf "\n======== Install packages ========\n"
PACKAGES=(
  "chezmoi"

  # IMPORTANT
  "niri"
  "dux-shell"
  "quickshell"
  "matugen"
  "polkit-kde-agent"
  "sddm"
  "sddm-silent-theme"
  "kanshi"
  "xdg-desktop-portal-gtk"
  "xdg-desktop-portal-gnome"
  "gnome-keyring" # Need this on systems that are not a full DE like Niri. # TODO: Switch to `keypassxc` for more advanced controls
  "seahorse"

  # Essentials
  "swww"

  "adw-gtk-theme" # Force correct (dark) theme for some stubborn apps (e.g. `gnome-keyring` prompt)
  "sassc" # For Colloid-gtk-theme (https://github.com/vinceliuice/Colloid-gtk-theme#)

  "qt5ct"
  "qt6ct-kde"
  "darkly-bin"
  "papirus-icon-theme"
  "papirus-folders-catppuccin-git"
  "dolphin"
  "archlinux-xdg-menu"
  # "xdg-desktop-portal-kde" # Use KDE for most portals instead of ugly Gnome/GTK (turned off because it's being timed out when using as the default portal)

  "yazi"
  "xdg-desktop-portal-termfilechooser-hunkyburrito-git" # Use `yazi` for the File Chooser portal

  "brave-bin"

  "ttf-jetbrains-mono-nerd"
  "bibata-cursor-theme-bin"
  "fcitx5-im"
  "fcitx5-bamboo"

  # Security & Privacy
  "prek" # `pre-commit` re-engineered in Rust
  "bitwarden"
  "1password"
  "cloudflare-warp-bin"
  "proton-vpn-gtk-app"
  "tailscale"

  # Terminal
  "kitty"
  "tmux"
  "mise"
  "ripgrep"
  "fd"
  "eza"
  "starship"
  "zoxide"
  "fish"
  "fisher"
  "lazygit"
  "git-delta" # For `lazygit` diff view
  "difftastic" # Syntax-awared CLI diff
  "dust"
  "tokei"
  "jdupes" # `yazi` plugin
  "ouch" # `yazi` plugin

  # Development
  "nvim"
  "zed"
  "android-studio"

  "just"
  "rustup"
  "mold" # Fastest linker to improve Rust compile time
  "clang"
  "sccache"
  "go"
  "libyaml" # To install ruby
  "postgresql"
  "mariadb"
  "valkey"
  "duckdb"

  "github-cli"
  "claude-code"

  # File Transfer
  "syncthing"
  "syncthingtray"
  "qbittorrent"

  # Media & Utilities
  "libreoffice-still"
  "grim"
  "tensaku-bin"
  "qview"
  "gimp"
  "vlc"
  "mpv"
  "spotify"
  "obsidian"
  "rustdesk-bin"
  "okular"
  "kruler"

  # Social
  "ferdium-bin"
  "slack-desktop"

  # Extras
  "vivaldi"
  "vivaldi-ffmpeg-codecs"
)
paru -Sy --needed "${PACKAGES[@]}"

