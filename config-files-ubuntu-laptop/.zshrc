# ~/.zshrc – Shell behavior, Prompt, Plugins, Aliases

# -------------------------------------------------------------
# History and Shell options
# -------------------------------------------------------------
# History:
HISTFILE=$HOME/.histfile
HISTSIZE=1000
SAVEHIST=1000
#
# Shell options:
setopt autocd         # Pass just directory to cd into it 
setopt beep           # Beep on error
setopt extendedglob   # Advanced globbing
setopt nomatch        # Avoid glob errors
setopt notify         # Job status notifications

# -------------------------------------------------------------
# Aliases
# -------------------------------------------------------------
# For a full list of active aliases, run `alias`

alias cls="clear"
alias refreshenv="exec $SHELL"
alias gedit="gnome-text-editor" # GNOME's bundled text editor isn't GEdit
alias diskinfo="lsblk -o NAME,MOUNTPOINTS,TYPE,FSTYPE,FSVER,SIZE,FSUSED,FSAVAIL,MODEL,LABEL,UUID"

# bat - Colored cat
alias cat="batcat" # bat command named 'batcat' in Ubuntu
# eza - Colored ls
alias ls="eza"
alias la="eza -a"
alias ll="eza -alh"
alias tree="eza --tree"
# bat as a previewer for fzf
alias fzf="fzf --preview 'batcat --color=always --line-range=:500 {}' --preview-window '~3'"
# Colorizing man pages
export MANPAGER="sh -c 'col -bx | batcat -l man -p'"
export MANROFFOPT="-c"

# Monitor Brightness control:
alias get-brightness="ddcutil getvcp 10"
alias set-brightness="ddcutil setvcp 10"
alias bright++="ddcutil setvcp 10 + 5"
alias bright--="ddcutil setvcp 10 - 5"
# Set brightness to zero after 7PM
# if [[ $(date +"%H") -ge 19 ]]; then
#   set-brightness 0
# fi

# Development aliases:
# alias c="code"
alias vi=nvim
alias fr="flutter run"
alias fc="flutter clean"
#alias fvm-start="flutter pub global activate fvm"
alias start-dev-venv="source $HOME/.venv-global/dev-tools/bin/activate"

# Update Versions:
# alias fnm-node-update="fnm install lts-latest && fnm default lts-latest"

# -------------------------------------------------------------
# Prompt and Plugins
# -------------------------------------------------------------
# Starship prompt (fast and light-weight)
eval "$(starship init zsh)"

# Source manually installed local ZSH Plugins:
source $HOME/.zsh_plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source $HOME/.zsh_plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Zoxide (fast enough to load immediately)
eval "$(zoxide init zsh)"

# -------------------------------------------------------------
# Fast SSH Agent Setup
# -------------------------------------------------------------
# Path to a tiny file where we save the background agent's connection details
SSH_ENV="$HOME/.ssh/agent-env"

# If that file already exists from an earlier terminal tab, load those settings into this tab
if [ -f "$SSH_ENV" ]; then
  . "$SSH_ENV" > /dev/null
fi

# Check if the agent is actually running (is the address empty OR is the socket file missing?)
if [ -z "$SSH_AUTH_SOCK" ] || [ ! -S "$SSH_AUTH_SOCK" ]; then
  # Start a fresh background ssh-agent and apply its output to the current terminal
  eval "$(ssh-agent -s)" > /dev/null
  # Save the new agent's address (SOCK) and process ID (PID) so future tabs can reuse it
  {
    echo "export SSH_AUTH_SOCK=$SSH_AUTH_SOCK"
    echo "export SSH_AGENT_PID=$SSH_AGENT_PID"
  } > "$SSH_ENV"
  # Lock down the file permissions so only your user account can read/write it
  chmod 600 "$SSH_ENV"
fi

# -------------------------------------------------------------
# Completions
# -------------------------------------------------------------
# Load zsh-completions
fpath+=$HOME/.zsh_plugins/zsh-completions/src

# Compinstall metadata (if you might run `compinstall` again)
zstyle :compinstall filename "$HOME/.zshrc"

# Load completion system with caching
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit -C
else
  compinit
fi

# Enables menu-based selection when using tab-completion
zstyle ':completion:*' menu select

# -------------------------------------------------------------
# Key Bindings
# -------------------------------------------------------------
bindkey '\e[1;5D' backward-word  # Ctrl+Left (WezTerm)
bindkey '\e[1;5C' forward-word   # Ctrl+Right (WezTerm)
bindkey '\e[5D' backward-word    # Alt fallback
bindkey '\e[5C' forward-word

# -------------------------------------------------------------
# Optional: Benchmarking
# -------------------------------------------------------------
# To check: zprof
zmodload zsh/zprof


# -------------------------------------------------------------
# Dynamic Tooling (Moved from .zshenv)
# -------------------------------------------------------------

# SDKMAN! 
[[ -s "$SDKMANDIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"

# fnm (Fast Node Manager)
export FNM_DIR="$HOME/.local/share/fnm"
if [[ -d "$FNM_DIR" ]]; then
  path=("$FNM_DIR" $path)
  export PATH
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

