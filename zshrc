# -----------------------------------------------------------------------------
# PATH
# -----------------------------------------------------------------------------
typeset -U path fpath   # keep entries unique
#path+=("$HOME/.local/bin" "$HOME/.cargo/bin" "$HOME/.local/neovim/bin" "$HOME/go/bin" "/opt/zig" "/opt")
path+=("$HOME/.local/bin" "$HOME/.cargo/bin" "$HOME/go/bin")

# -----------------------------------------------------------------------------
# Completions
# fpath must be set BEFORE compinit, or those completions are never found.
# -----------------------------------------------------------------------------
fpath+=("$HOME/.zsh/zsh-completions" "$XDG_CONFIG_HOME/zsh/site-completions" "$HOME/.docker/completions")

autoload -Uz compinit
# Only rescan fpath if the dump is >24h old; otherwise trust the cache (fast).
if [[ -n $HOME/.zcompdump(#qN.mh+24) ]]; then
    compinit
else
    compinit -C
fi

# -----------------------------------------------------------------------------
# Options
# -----------------------------------------------------------------------------
setopt DOT_GLOB EXTENDED_GLOB GLOB_COMPLETE auto_cd
setopt INC_APPEND_HISTORY SHARE_HISTORY HIST_EXPIRE_DUPS_FIRST HIST_IGNORE_DUPS
setopt HIST_FIND_NO_DUPS HIST_REDUCE_BLANKS HIST_SAVE_NO_DUPS HIST_IGNORE_SPACE
HISTFILE="$HOME/.zsh_history"
HISTSIZE=1000000
SAVEHIST=1000000

# -----------------------------------------------------------------------------
# Environment
# -----------------------------------------------------------------------------
export TERM="xterm-256color"
export GPG_TTY=$(tty)
export GOPATH="$HOME/go"
export GOBIN="$GOPATH/bin"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export VIMCONFIG="$XDG_CONFIG_HOME/nvim"
export EDITOR="/usr/local/bin/nvim"
export ZK_NOTEBOOK_DIR="$HOME/slipbox"

# -----------------------------------------------------------------------------
# Aliases
# -----------------------------------------------------------------------------
alias ls='eza -s extension'
alias l="ls" ll="ls --oneline" la="ls -al"
alias lt='ls --tree --ignore-glob=zig-out --ignore-glob=zig-pkg --ignore-glob=__pycache__'
alias reload="source ~/.zshrc"
alias rc="$EDITOR $HOME/.zshrc"
alias untar='tar -xvf'
alias targz='tar -czvf'
alias sed='sed -E'
alias c='z'
alias e=$EDITOR x='exit'
alias n="cd $VIMCONFIG && $EDITOR $VIMCONFIG/init.lua"
alias g='jj config edit --user'
alias t="touch"

# -----------------------------------------------------------------------------
# Vim Mode
# -----------------------------------------------------------------------------
bindkey -v
export KEYTIMEOUT=1

# Sane editing keys that vi mode otherwise breaks
bindkey '^?' backward-delete-char       # backspace deletes past insert point
bindkey '^w' backward-kill-word
bindkey '^r' history-incremental-search-backward

# -----------------------------------------------------------------------------
# FZF
# -----------------------------------------------------------------------------
FD_OPTIONS="--hidden --follow --exclude .git --exclude node_modules --exclude zig-out --exclude .zig-cache"
export FZF_DEFAULT_COMMAND='rg --files'
export FZF_CTRL_T_COMMAND="fd $FD_OPTIONS"
export FZF_ALT_C_COMMAND="fd --type d $FD_OPTIONS"
export FZF_DEFAULT_OPTS="
    --color=bg:-1,bg+:#3a424a
    --color=fg:#d3c6aa,fg+:#d3c6aa
    --color=hl:#7fbbb3,hl+:#7fbbb3
    --color=info:#dbbc7f,border:#7a8478
    --color=prompt:#a7c080,pointer:#d699b6
    --color=marker:#e67e80,spinner:#83c092,header:#859289
    --height=80% --layout=reverse --info=inline
    --border=rounded --margin=1 --padding=1"

source <(fzf --zsh)

# -----------------------------------------------------------------------------
# Prompt
# -----------------------------------------------------------------------------
PROMPT=$'\n%5~ %B%F{cyan}>%f%b '

# -----------------------------------------------------------------------------
# Plugins
# -----------------------------------------------------------------------------
source "$HOME/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$HOME/.zsh/zsh-history-substring-search/zsh-history-substring-search.zsh"

# substring search needs bindings to do anything
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey -M vicmd 'k' history-substring-search-up
bindkey -M vicmd 'j' history-substring-search-down

# Zoxide
eval "$(zoxide init zsh)"

# uv
. "$HOME/.local/bin/env"

source <(jj util completion zsh)

# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<

. "$HOME/.local/share/../bin/env"
