# ── Docs and Refers ────────────────────────────────────────────────────────────────────
#
# Docs: https://zsh.sourceforge.io/Doc/
# oh-my-zsh: https://github.com/ohmyzsh/ohmyzsh/wiki
# Plugins list: https://github.com/ohmyzsh/ohmyzsh/wiki/Plugins
# Themes list: https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
#
# ── Docs and Refers ────────────────────────────────────────────────────────────────────

# ── Start ────────────────────────────────────────────────────────────────────

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="robbyrussell"
ZSH_THEME="ys"

export ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  zsh-syntax-highlighting
  zsh-autosuggestions
  vi-mode
)

source $ZSH/oh-my-zsh.sh

# ── oh-my-config modules ──────────────────────────────────────────────────────
# 加载顺序：
#   ~/.zshrc（包装文件，设置 OH_MY_CONFIG）
#     → zsh/.zshrc（本文件，ohmyzsh 初始化）
#       → exports.zsh（环境变量）
#       → aliases.zsh（别名）
#       → functions.zsh（自定义函数）
#       → platform/*.zsh（平台专属配置）
#         → ~/.zshrc.local（本机专属配置，不进仓库）
source $OH_MY_CONFIG/zsh/exports.zsh
source $OH_MY_CONFIG/zsh/aliases.zsh
source $OH_MY_CONFIG/zsh/functions.zsh

# ── Platform-specific ─────────────────────────────────────────────────────────
case "$(uname -s)" in
  Darwin)
    source $OH_MY_CONFIG/zsh/platform/macos.zsh
    ;;
  Linux)
    if grep -qi microsoft /proc/version 2>/dev/null; then
      source $OH_MY_CONFIG/zsh/platform/wsl2.zsh
    else
      source $OH_MY_CONFIG/zsh/platform/linux.zsh
    fi
    ;;
esac

# ── Machine-local config (not in git) ────────────────────────────────────────
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
