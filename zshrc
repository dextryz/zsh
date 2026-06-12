# Load completions once
autoload -Uz compinit && compinit

#eval "$(ssh-agent -s)"
#ssh-add ~/.ssh/id_rubvs

# -----------------------------------------------------------------------------
# PATH
# -----------------------------------------------------------------------------
path+=("$HOME/.local/bin" "$HOME/.cargo/bin" "$HOME/.local/neovim/bin" "$HOME/go/bin" "/opt/zig" "/opt")
#path+=("$HOME/.local/go/bin" "$HOME/.local/bin" "$HOME/.cargo/bin" "$HOME/.local/neovim/bin")

# -----------------------------------------------------------------------------
# Options
# -----------------------------------------------------------------------------
setopt DOT_GLOB EXTENDED_GLOB GLOB_COMPLETE auto_cd
setopt INC_APPEND_HISTORY SHARE_HISTORY HIST_EXPIRE_DUPS_FIRST HIST_IGNORE_DUPS
setopt HIST_FIND_NO_DUPS HIST_REDUCE_BLANK""S HIST_SAVE_NO_DUPS
HISTFILE="$HOME/.zsh_history"
HISTSIZE=1000000
SAVEHIST=1000000

# -----------------------------------------------------------------------------
# Environment
# -----------------------------------------------------------------------------
#export AWS_PROFILE=elastic-observability
export TERM="xterm-256color"
export GPG_TTY=$(tty)
#export CGO_LDFLAGS="$(go env CGO_LDFLAGS) -Xlinker -no_warn_duplicate_libraries"
export GOPATH="$HOME/go"
export GOBIN=${GOBIN:-$(go env GOPATH)/bin}
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export VIMCONFIG="$XDG_CONFIG_HOME/nvim"
export EDITOR="/opt/nvim"
export ZK_NOTEBOOK_DIR="$HOME/slipbox"

# -----------------------------------------------------------------------------
# Aliases
# -----------------------------------------------------------------------------
alias ls='eza -s extension'
alias l="ls" ll="ls --oneline" la="ls -al"
alias lt='ls --tree --ignore-glob=zig-out --ignore-glob=zig-pkg'
alias reload="source ~/.zshrc"
alias rc="$EDITOR $HOME/.zshrc"
alias untar='tar -xvf'
alias targz='tar -czvf'
alias sed='sed -E'
alias c='z'
alias e=$EDITOR x='exit'
alias n="cd $VIMCONFIG && $EDITOR $VIMCONFIG/init.lua"
alias g="$EDITOR $HOME/.gitconfig"
alias t="touch"

# -----------------------------------------------------------------------------
# Vim Mode
# -----------------------------------------------------------------------------
bindkey -v
export KEYTIMEOUT=1

# -----------------------------------------------------------------------------
# FZF
# -----------------------------------------------------------------------------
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
autoload -Uz add-zsh-hook vcs_info
setopt prompt_subst
add-zsh-hook precmd vcs_info
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' unstagedstr ' %F{yellow}*%f'
zstyle ':vcs_info:*' stagedstr ' %F{green}+%f'
zstyle ':vcs_info:git:*' formats '[%b]%u%c'
PROMPT=$'\n%5~ %B%F{240}${vcs_info_msg_0_}%f%b %B%F{cyan}>%f%b '

# -----------------------------------------------------------------------------
# Plugins & Completions (lazy-loaded)
# -----------------------------------------------------------------------------
fpath+=("$HOME/.zsh/zsh-completions" "$XDG_CONFIG_HOME/zsh/site-completions" "$HOME/.docker/completions")

# Lazy-load heavy completions
#zstyle ':completion:*:*:kubectl:*' menu select
autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/terraform terraform

# Plugins
source "$HOME/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$HOME/.zsh/zsh-history-substring-search/zsh-history-substring-search.zsh"

# Defer fzf, kubectl, helm completions until first use
#function _load_fzf() { source <(fzf --zsh); unfunction _load_fzf }
#function _load_kubectl() { source <(kubectl completion zsh); unfunction _load_kubectl }
#function _load_helm() { source <(helm completion zsh); unfunction _load_helm }
#alias fzf='_load_fzf && fzf'
#alias k='kubectl'
#alias helm='_load_helm && helm'

# Zoxide
eval "$(zoxide init zsh)"

## Set Go installation path (GOROOT)
#export GOROOT=$HOME/go
#export PATH=$PATH:$GOROOT/bin
#
## Set Go workspace (GOPATH)
#export GOPATH=$HOME/code/go
#export PATH=$PATH:$GOPATH/bin

# Set GOPATH (your workspace)
#export GOPATH="$HOME/code/go"     # Where your code lives

# Add Go binaries to PATH
#export PATH="$PATH:$(go env GOPATH)/bin"  # This will be ~/code/go/bin

# If you have Go installed locally in ~/.local/go (like your path shows)
#export PATH="$PATH:$HOME/.local/go/bin"

. "$HOME/.local/share/../bin/env"

source <(jj util completion zsh)
