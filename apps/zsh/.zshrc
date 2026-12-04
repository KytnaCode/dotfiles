#!/usr/bin/env bash
# All environment ZSH_CUSTOM_* variables are mean to be set in variablesFile to adjust platform dependent behaviours
# like get antidote path.

# Helpers
source_if_exists() {
	if [[ -f "$1" ]]; then
		source "$1" # shuck: ignore=C002
	fi
}

variablesFile="$HOME/.variables.zsh"
overridesFile="$HOME/.nix-overrides.zshrc"

source_if_exists "$variablesFile"

if [[ -f "$ZSH_CUSTOM_ANTIDOTE_PATH" ]]; then
	source "$ZSH_CUSTOM_ANTIDOTE_PATH" # shuck: ignore=C002
	antidote load
fi

if (( $+commands[direnv])); then
	eval "$(direnv hook zsh)"
fi

if (( $+commands[bun])); then
	eval "$(bun completions)"
fi

if (( $+commands[starship])); then
	eval "$(starship init zsh)"
fi

if (( $+commands[zoxide])); then
	eval "$(zoxide init zsh)"
fi

if (( $+commands[taplo])); then
	eval "$(taplo completions zsh)"
fi

if (( $+commands[uv])); then
	eval "$(uv generate-shell-completion zsh)"
	eval "$(uvx generate-shell-completion zsh)"
fi

# Keybindings
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey "^[OA" up-line-or-beginning-search
bindkey "^[OB" down-line-or-beginning-search

# Configuration
COMPLETION_WAITING_DOTS="true" # shuck: ignore=C001

## Case insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select

# Aliases
alias zsh-plugin-reload='antidote bundle < ~/.zsh_plugins.txt > ~/.zsh_plugins.zsh'
alias useflake='echo "use_flake" > .envrc'
alias jrctl='journalctl -xeb'
alias todayd='mkdir "$(date -I)"'
alias todayf='touch "$(date -I)"'
alias cdtoday='cd "$(date -I)"'

# Functions

runbg() {
	($SHELL -c "$@" >/dev/null 2>&1 &)
}

source_if_exists "$overridesFile"
