#!/usr/bin/env bash
set -euo pipefail  # 遇到错误立即退出，未定义变量报错，管道错误传递

# 获取脚本所在目录的绝对路径
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# 加载公共函数：log_*、detect_os、detect_pkg_manager、pkg_install 等
source "$SCRIPT_DIR/scripts/utils.sh"

# 支持的模块列表
ALL_MODULES=(vim nvim zsh ohmyzsh kitty)
# 记录安装失败的模块
FAILED_MODULES=()

# ── Module installers ─────────────────────────────────────────────────────────

install_vim() {
  # 已安装则跳过
  if command -v vim &>/dev/null; then
    log_info "vim already installed"
    return 0
  fi
  log_info "Installing vim..."
  pkg_install vim
}

install_nvim() {
  # 已安装则跳过
  if command -v nvim &>/dev/null; then
    log_info "nvim already installed"
    return 0
  fi
  log_info "Installing nvim..."
  local mgr
  mgr=$(detect_pkg_manager)
  case "$mgr" in
    apt)
      # apt 仓库的 nvim 版本通常较旧，优先用 snap
      if command -v snap &>/dev/null; then
        sudo snap install nvim --classic
      else
        pkg_install neovim
      fi
      ;;
    brew)   brew install neovim ;;
    dnf)    sudo dnf install -y neovim ;;
    pacman) sudo pacman -S --noconfirm neovim ;;
    zypper) sudo zypper install -y neovim ;;
    *)
      log_error "Cannot install nvim: no supported package manager"
      return 1
      ;;
  esac
}

install_zsh() {
  # 已安装则跳过
  if command -v zsh &>/dev/null; then
    log_info "zsh already installed"
    return 0
  fi
  log_info "Installing zsh..."
  pkg_install zsh
}

install_ohmyzsh() {
  # 已安装则跳过（检测 ~/.oh-my-zsh 目录）
  if [ -d "${HOME}/.oh-my-zsh" ]; then
    log_info "oh-my-zsh already installed"
    return 0
  fi
  log_info "Installing oh-my-zsh..."
  # oh-my-zsh 依赖 zsh，先检查
  if ! command -v zsh &>/dev/null; then
    log_error "zsh is required before installing oh-my-zsh"
    return 1
  fi
  # RUNZSH=no 防止安装后自动切换 shell 打断脚本；CHSH=no 不修改默认 shell
  RUNZSH=no CHSH=no sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
}

install_kitty() {
  # 已安装则跳过
  if command -v kitty &>/dev/null; then
    log_info "kitty already installed"
    return 0
  fi
  log_info "Installing kitty..."
  local os
  os=$(detect_os)
  case "$os" in
    macos)
      # macOS 优先用 brew cask，没有 brew 则用官方安装脚本
      if command -v brew &>/dev/null; then
        brew install --cask kitty
      else
        curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
      fi
      ;;
    linux|wsl2)
      # Linux / WSL2 使用官方安装脚本
      curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
      ;;
    *)
      log_error "Cannot install kitty: unsupported OS"
      return 1
      ;;
  esac
}

# ── Runner ────────────────────────────────────────────────────────────────────

run_module() {
  local module=$1
  log_info "Installing $module..."
  # 调用对应的 install_<module> 函数，失败则记录但不中断其他模块
  if ! "install_${module}"; then
    log_warn "[$module] installation failed"
    FAILED_MODULES+=("$module")
  else
    log_ok "[$module] done"
  fi
}

# ── Main ──────────────────────────────────────────────────────────────────────

main() {
  # 未指定模块时安装全部
  local modules=("$@")
  if [ ${#modules[@]} -eq 0 ]; then
    modules=("${ALL_MODULES[@]}")
  fi

  for module in "${modules[@]}"; do
    # 检查模块是否存在对应的安装函数
    if ! declare -f "install_${module}" &>/dev/null; then
      log_warn "Unknown module: $module (available: ${ALL_MODULES[*]})"
      FAILED_MODULES+=("$module")
      continue
    fi
    run_module "$module"
  done

  echo ""
  if [ ${#FAILED_MODULES[@]} -gt 0 ]; then
    # 汇总失败模块，给出重试命令
    log_warn "Failed modules: ${FAILED_MODULES[*]}"
    log_warn "Retry with: ./install.sh ${FAILED_MODULES[*]}"
    exit 1
  else
    log_ok "All modules installed successfully"
  fi
}

main "$@"
