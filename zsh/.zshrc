source ~/.config/zsh/cachyos-config.zsh

# Aliases
alias gs="git status --short --branch"

# Development tools
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
#
# Starship prompt
eval "$(starship init zsh)"

# Zoxide
eval "$(zoxide init zsh)"# Zoxide
