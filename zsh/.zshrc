# ============================================================================
# Starship Prompt (Beautiful CLI)
# ============================================================================
eval "$(starship init zsh)"

# ============================================================================
# Oh My Zsh
# ============================================================================
export ZSH="$HOME/.oh-my-zsh"

# Plugins (keep your existing ones)
plugins=(
    git
    zsh-autosuggestions
    zsh-completions
    zsh-syntax-highlighting
    kubectl
    docker
    docker-compose
)

source $ZSH/oh-my-zsh.sh

# ============================================================================
# SDKMAN
# ============================================================================
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# ============================================================================
# PNPM
# ============================================================================
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# ============================================================================
# Krew (kubectl plugin manager)
# ============================================================================
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

# ============================================================================
# Cargo (Rust)
# ============================================================================
[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

# ============================================================================
# PATH
# ============================================================================
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.npm-global/bin:$PATH"
export PATH="$HOME/bin:$PATH"

# ============================================================================
# Editor
# ============================================================================
export EDITOR=nvim
export VISUAL=nvim

# ============================================================================
# Kubectl Completions
# ============================================================================
if command -v kubectl &>/dev/null; then
    source <(kubectl completion zsh)
    alias k=kubectl
    complete -F __start_kubectl k
fi

# ============================================================================
# Custom Aliases
# ============================================================================
alias soapui="GDK_SCALE=2 GDK_DPI_SCALE=0.5 /home/bouanani/Downloads/SoapUI-x64-5.9.0.sh"
alias helpers='cd ~/Documents/helpers'

# ============================================================================
# Custom Functions
# ============================================================================
# Kill process on specific port
killport() {
    if [[ -z "$1" ]]; then
        echo "Usage: killport <port_number>"
        return 1
    fi
    sudo kill -9 $(sudo lsof -t -i :$1) 2>/dev/null && echo "✅ Killed process on port $1" || echo "❌ No process on port $1"
}

# ============================================================================
# Zellij Aliases & Functions
# ============================================================================
alias zj='~/bin/zj'
alias zjs='zellij --layout spring'
alias zjd='zellij --layout docker'
alias zjdb='zellij --layout db'
alias zjf='zellij --layout frontend'
alias zl='zellij list-sessions'
alias za='zellij attach'
alias zk='zellij kill-session'
alias zkall='zellij kill-all-sessions'

# Quick Spring Boot project launch
zjspring() {
    if [[ -f "pom.xml" ]]; then
        zj "$(basename "$PWD")" .
    else
        echo "❌ Not a Maven project (pom.xml not found)"
    fi
}

# Quick Docker project launch
zjdocker() {
    if [[ -f "docker-compose.yml" ]] || [[ -f "docker-compose.yaml" ]]; then
        zj "$(basename "$PWD")-docker" .
    else
        echo "❌ No docker-compose.yml found"
    fi
}

# ============================================================================
# Additional Useful Aliases
# ============================================================================
alias ll='ls -lAh --color=auto'
alias la='ls -A --color=auto'
alias l='ls -CF --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias cl='clear'
alias h='history'
alias grep='grep --color=auto'
alias df='df -h'
alias du='du -h'
alias free='free -h'

# Git shortcuts
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --all --decorate'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'

# Docker shortcuts
alias d='docker'
alias dc='docker compose'
alias dps='docker ps'
alias dpa='docker ps -a'
alias di='docker images'
alias dlog='docker logs -f'

# Maven shortcuts
alias mvnc='mvn clean'
alias mvnci='mvn clean install'
alias mvncs='mvn clean install -DskipTests'
alias mvnrun='mvn spring-boot:run'

# ============================================================================
# Colorful ls (using eza if available, fallback to ls)
# ============================================================================
if command -v eza &>/dev/null; then
    alias ls='eza --icons --group-directories-first'
    alias ll='eza -lah --icons --group-directories-first'
    alias tree='eza --tree --icons'
fi

# ============================================================================
# Better cat (using bat if available)
# ============================================================================
if command -v bat &>/dev/null; then
    alias cat='bat --style=auto'
fi

# ============================================================================
# Auto-start Zellij on terminal launch (optional)
# ============================================================================
# Uncomment below to auto-start Zellij
# if [[ -z "$ZELLIJ" ]]; then
#     if [[ "$ZELLIJ_AUTO_ATTACH" == "true" ]]; then
#         zellij attach -c
#     else
#         zellij
#     fi
# fi

# ============================================================================
# FZF Configuration
# ============================================================================
if command -v fzf &>/dev/null; then
    # Ctrl-R for history search
    source /usr/share/doc/fzf/examples/key-bindings.zsh 2>/dev/null
    source /usr/share/doc/fzf/examples/completion.zsh 2>/dev/null
    
    # Use fd instead of find
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    
    # Preview files
    export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always --line-range :500 {}'"
fi

# ============================================================================
# Zellij Detection in Prompt
# ============================================================================
if [[ -n "$ZELLIJ" ]]; then
    export STARSHIP_ZELLIJ="true"
fi

# ============================================================================
# Auto-update Zellij tab name with current directory
# ============================================================================
if [[ -n "$ZELLIJ" ]]; then
    update_zellij_tab_name() {
        if [[ -n "$ZELLIJ" ]]; then
            local tab_name=""
            if git rev-parse --git-dir > /dev/null 2>&1; then
                # If in git repo, show repo name
                tab_name=$(basename "$(git rev-parse --show-toplevel)")
            else
                # Otherwise show current directory
                tab_name=$(basename "$PWD")
            fi
            command nohup zellij action rename-tab "$tab_name" >/dev/null 2>&1
        fi
    }
    
    # Update on directory change
    chpwd_functions+=(update_zellij_tab_name)
fi
