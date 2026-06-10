# 命令别名

alias zc="vim ~/.zshrc"
alias zs="source ~/.zshrc"
alias zcl="vim ~/.zshrc.local"
alias ve="source .venv/bin/activate"
alias dve="deactivate"
alias nv="nvim"
alias cf='cd $(ls | fzf)'
kstt() { kitty @ set-tab-title "${*:-${PWD##*/}}" }

