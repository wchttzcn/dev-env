# Sourced by the scripts in ./runs (not executable, so ./run skips it).

# darwin | arch | unsupported
detect_os() {
  if [[ $OSTYPE == darwin* ]]; then
    echo darwin
  elif [[ -f /etc/arch-release ]] || command -v pacman >/dev/null 2>&1; then
    echo arch
  else
    echo unsupported
  fi
}

# Install Arch packages from the official repos or the AUR.
# Prefers an AUR helper (Omarchy ships yay); falls back to pacman.
arch_install() {
  if command -v yay >/dev/null 2>&1; then
    yay -S --needed --noconfirm "$@"
  elif command -v paru >/dev/null 2>&1; then
    paru -S --needed --noconfirm "$@"
  else
    sudo pacman -S --needed --noconfirm "$@"
  fi
}

unsupported() {
  echo "$(basename "$0"): unsupported OS ($OSTYPE). Supported: macOS, Arch/Omarchy." >&2
  exit 1
}
