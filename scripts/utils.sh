#!/usr/bin/env bash

# ── Logging ──────────────────────────────────────────────────────────────────

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
RESET='\033[0m'

log_info()  { echo -e "${CYAN}[INFO]${RESET}  $*"; }
log_ok()    { echo -e "${GREEN}[OK]${RESET}    $*"; }
log_warn()  { echo -e "${YELLOW}[WARN]${RESET}  $*" >&2; }
log_error() { echo -e "${RED}[ERROR]${RESET} $*" >&2; }

# ── OS / Package manager detection ───────────────────────────────────────────

detect_os() {
  case "$(uname -s)" in
    Darwin) echo "macos" ;;
    Linux)
      if grep -qi microsoft /proc/version 2>/dev/null; then
        echo "wsl2"
      else
        echo "linux"
      fi
      ;;
    *) echo "unknown" ;;
  esac
}

detect_pkg_manager() {
  if   command -v apt     &>/dev/null; then echo "apt"
  elif command -v dnf     &>/dev/null; then echo "dnf"
  elif command -v pacman  &>/dev/null; then echo "pacman"
  elif command -v zypper  &>/dev/null; then echo "zypper"
  elif command -v brew    &>/dev/null; then echo "brew"
  else echo "unknown"
  fi
}

pkg_install() {
  local pkg=$1
  local mgr
  mgr=$(detect_pkg_manager)
  case "$mgr" in
    apt)    sudo apt install -y "$pkg" ;;
    dnf)    sudo dnf install -y "$pkg" ;;
    pacman) sudo pacman -S --noconfirm "$pkg" ;;
    zypper) sudo zypper install -y "$pkg" ;;
    brew)   brew install "$pkg" ;;
    *)
      log_error "No supported package manager found. Please install '$pkg' manually."
      return 1
      ;;
  esac
}

# ── File helpers ──────────────────────────────────────────────────────────────

BACKUP_DIR="${HOME}/.config-backup/$(date +%Y%m%d_%H%M%S)"

backup_file() {
  local target=$1
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mkdir -p "$BACKUP_DIR"
    local dest="${BACKUP_DIR}/$(basename "$target")"
    mv "$target" "$dest"
    log_info "Backed up $(basename "$target") → $dest"
  fi
}

create_link() {
  local src=$1
  local dest=$2

  if [ ! -e "$src" ]; then
    log_error "Source does not exist: $src"
    return 1
  fi

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ]; then
    local current
    current=$(readlink "$dest")
    if [ "$current" = "$src" ]; then
      log_info "Already linked: $dest → $src"
      return 0
    else
      log_warn "Replacing existing symlink: $dest (was → $current)"
      rm "$dest"
    fi
  else
    backup_file "$dest"
  fi

  ln -sf "$src" "$dest"
  log_ok "Linked: $dest → $src"
}
