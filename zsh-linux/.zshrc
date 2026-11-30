# Keep PATH/FPATH free of duplicates
typeset -U path fpath

export EDITOR="nvim"

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/.state"

export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
export NODE_REPL_HISTORY="$XDG_DATA_HOME/node_repl_history"
export COREPACK_HOME="$XDG_DATA_HOME/node/corepack"
export PNPM_HOME="$XDG_DATA_HOME/pnpm"
export NVM_DIR="$XDG_DATA_HOME/nvm"

export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export CARGO_HOME="$XDG_DATA_HOME/cargo"

export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
export GRADLE_USER_HOME="$XDG_DATA_HOME/gradle"
export _ZO_DATA_DIR="$XDG_DATA_HOME/zoxide"

export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1E1E2E,spinner:#F5E0DC,hl:#89B4FA \
--color=fg:#CDD6F4,header:#89B4FA,info:#89B4FA,pointer:#89B4FA \
--color=marker:#89B4FA,fg+:#CDD6F4,prompt:#89B4FA,hl+:#89B4FA \
--color=selected-bg:#45475A \
--color=border:#6C7086,label:#CDD6F4"

if type bat &>/dev/null; then
    export MANPAGER="sh -c 'col -bx | bat -l man -p'"
    alias cat="bat"
fi

# Silicon doesn't seem to support ~ or $HOME
if type silicon &>/dev/null; then
    alias silicon="silicon --theme=\"~/dotfiles/bat/.config/bat/themes/Catppuccin Mocha.tmTheme\""
fi

# Catppuccin styles; must be set before zsh-syntax-highlighting loads
source ~/dotfiles/.extra_files/zsh_syntax_highlighting.zsh

# Zinit
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

# Extra completion definitions have to be on fpath before compinit runs
zinit ice depth=1; zinit light zsh-users/zsh-completions

HISTSIZE=20000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE

bindkey -e

setopt sharehistory
setopt extended_history
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups
setopt hist_reduce_blanks

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no

autoload -U compinit && compinit
zinit cdreplay -q

# Loaded after the first prompt (turbo), in this order:
# fzf-tab after compinit, autosuggestions next, syntax highlighting last.
zinit wait lucid depth=1 light-mode for \
    Aloxaf/fzf-tab \
    atload"_zsh_autosuggest_start" zsh-users/zsh-autosuggestions \
    zsh-users/zsh-syntax-highlighting

alias wget="wget --hsts-file=$XDG_DATA_HOME/wget-hsts"

alias ls='ls --color=auto'
[[ -f ~/clean.sh ]] && alias clean='~/clean.sh'
alias :q='exit'

[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

export QT_QPA_PLATFORMTHEME=qt5ct

path+=(/opt/swift/bin $HOME/.local/bin)
if type fzf &>/dev/null; then
    eval "$(fzf --zsh)"
fi
if type starship &>/dev/null; then
    eval "$(starship init zsh)"
fi
if type zoxide &>/dev/null; then
    eval "$(zoxide init --cmd cd zsh)"
fi

if type eza &>/dev/null; then
    alias ls='eza --color=auto --group-directories-first'
fi

if type sesh &>/dev/null; then
    source ~/dotfiles/.extra_files/sesh.zsh
fi
