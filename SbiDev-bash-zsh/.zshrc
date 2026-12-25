# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ============================================
#                     ZSH
# ============================================

# ============================================
# 1. PATH Y ENTORNO (lo más importante primero)
# ============================================

typeset -U path PATH

# Definir PNPM
export PNPM_HOME="$HOME/.local/share/pnpm"

# Cargar el entorno de Nix (Determinate Nix)
if [ -f /nix/var/nix/profiles/default/etc/profile.d/nix.sh ]; then
    . /nix/var/nix/profiles/default/etc/profile.d/nix.sh
fi

# Construir PATH como array (typeset -U deduplica)
path=(
    "$HOME/.nix-profile/bin"
    /nix/var/nix/profiles/default/bin
    "$HOME/.config/carapace/bin"
    "$HOME/.local/kitty.app/bin"
    "$HOME/.cargo/bin"
    "$HOME/.local/bin"
    "$PNPM_HOME/bin"
    "$HOME/.opencode/bin"
    /usr/local/bin /usr/bin /bin /sbin
    $path
)
export PATH

# NVM (Node Version Manager) — lazy load

export NVM_DIR="$HOME/.nvm"
_nvm_bin=""

if [ -r "$NVM_DIR/alias/default" ]; then
    _nvm_alias=$(tr -d '[:space:]' <"$NVM_DIR/alias/default")
    case "$_nvm_alias" in
    v* | [0-9]*)
        _nvm_pat="${_nvm_alias#v}"
        _nvm_bin=$(ls "$NVM_DIR/versions/node" 2>/dev/null | grep -E "^v${_nvm_pat}(\.|$)" | sort -V | tail -n1)
        ;;
    esac
    unset _nvm_alias _nvm_pat
fi

if [ -n "$_nvm_bin" ]; then
    path=("$NVM_DIR/versions/node/$_nvm_bin/bin" $path)
    unset _nvm_bin
else
    unset _nvm_bin
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
fi

nvm() {
    unset -f nvm
    if [ -s "$NVM_DIR/nvm.sh" ]; then
        \. "$NVM_DIR/nvm.sh"
        nvm "$@"
    else
        echo "nvm: $NVM_DIR/nvm.sh no encontrado" >&2
        return 127
    fi
}

export EDITOR="nvim"
export VISUAL="nvim"

# ============================================
# 2. OH-MY-ZSH Y PLUGINS (desde Nix)
# ============================================

# Usar Oh-My-Zsh de Nix directamente
export ZSH="$HOME/.nix-profile/share/oh-my-zsh"
ZSH_THEME=""

# Plugins de Oh-My-Zsh
plugins=(
    git
    fzf
    sudo
    copyfile
    copypath
    colored-man-pages
    docker
    docker-compose
)

# Cargar powerlevel10k desde Nix (SIEMPRE primero)
if [ -f "$HOME/.nix-profile/share/zsh-powerlevel10k/powerlevel10k.zsh-theme" ]; then
    source "$HOME/.nix-profile/share/zsh-powerlevel10k/powerlevel10k.zsh-theme"
fi

# Cargar Oh-My-Zsh
source $ZSH/oh-my-zsh.sh

# Cargar configuración de Powerlevel10k (si existe)
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Plugins adicionales (desde Nix)
# Zsh Syntax Highlighting
if [ -f "$HOME/.nix-profile/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
    source "$HOME/.nix-profile/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# Zsh Autosuggestions
if [ -f "$HOME/.nix-profile/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
    source "$HOME/.nix-profile/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

# ============================================
# 3. HERRAMIENTAS INTELIGENTES
# ============================================

# Zoxide - Navegación rápida
command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"

# Atuin - Historial mejorado
command -v atuin &>/dev/null && eval "$(atuin init zsh)"

# Carapace - Autocompletado avanzado
if command -v carapace &>/dev/null; then
    export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
    zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
    eval "$(carapace _carapace)"
fi

# ============================================
# 4. CONFIGURACIÓN DE HERRAMIENTAS
# ============================================

# FZF
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

# Historial
HISTSIZE=50000
SAVEHIST=100000
HISTFILE="$HOME/.zsh_history"
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY
#setopt SHARE_HISTORY

# ============================================
# 5. ALIASES
# ============================================

# Git
alias g='git'
alias gs='git status'
alias gss='git status -s'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit'
alias gcm='git commit -m'
alias gco='git checkout'
alias gd='git diff'
alias gl='git log --oneline --decorate --graph'
alias gp='git push'
alias gpl='git pull'
alias gb='git branch'
alias gba='git branch --all'
alias gst='git stash'
alias gstp='git stash pop'
alias gstl='git stash list'

# Docker
alias docker-start='sudo systemctl start docker containerd'
alias docker-stop='sudo systemctl stop docker containerd'
alias docker-restart='sudo systemctl restart docker containerd'
alias docker-status='sudo systemctl status docker containerd'

# Utilidades (herramientas Nix)
alias ls='eza --icons --group-directories-first'
alias ll='eza -l --icons --group-directories-first'
alias la='eza -la --icons --group-directories-first'
alias lt='eza --tree --icons --level=2'
alias tree='eza --tree'
alias treedir='eza -l --icons --tree --level 1'

# Kitty
alias kssh='kitty +kitten ssh'
alias kicat='kitty +kitten icat'

# Nix
alias nix-clean='nix profile wipe-history --older-than 30d && nix-collect-garbage -d && echo "✅ Nix cleaned: $(du -sh /nix/store | cut -f1) used"'
alias nix-list='nix profile list'
alias nix-count='nix profile list | grep -c "^Name:"'
alias nix-info='echo "📦 Paquetes: $(nix profile list | grep -c "^Name:")" && echo "💾 Espacio: $(du -sh /nix/store | cut -f1)"'
alias dnix-s='determinate-nixd status'
alias dnix-upd='sudo determinate-nixd upgrade'

# Alias para WOFF2
alias wofcom='woff2_compress'
alias wofdecom='woff2_decompress'

# Niri (captura de color de pantalla: RGB o HEX, copiado al portapapeles)
alias npc='niri-pick-color.sh'

# Security
alias rm='rm -i'
alias mv='mv -i'
alias cp='cp -i'

# Opencode
alias opencode-next='XDG_CONFIG_HOME="$HOME/.config/opencode-next" opencode --standalone'

# ============================================
# 6. FUNCIONES ÚTILES
# ============================================

# Crear directorio y entrar
mkcd() { mkdir -p "$1" && cd "$1"; }

# Extraer archivos
extracton() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2)   tar xjf "$1"     ;;
            *.tar.gz)    tar xzf "$1"     ;;
            *.bz2)       bunzip2 "$1"     ;;
            *.rar)       unrar x "$1"     ;;
            *.gz)        gunzip "$1"      ;;
            *.tar)       tar xf "$1"      ;;
            *.tbz2)      tar xjf "$1"     ;;
            *.tgz)       tar xzf "$1"     ;;
            *.zip)       unzip "$1"       ;;
            *.Z)         uncompress "$1"  ;;
            *.7z)        7z x "$1"        ;;
            *)           echo "No sé cómo extraer '$1'" ;;
        esac
    else
        echo "'$1' no es un archivo válido"
    fi
}

# Buscar archivos y directorios
ff() { find . -type f -iname "*$1*" 2>/dev/null; }
fdir() { find . -type d -iname "*$1*" 2>/dev/null; }

# go
export PATH="$PATH:$(go env GOPATH)/bin"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
