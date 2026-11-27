# ~/.zshenv – for persistent env setup, loads even in scripts
# Loads before login shells

# ---------------------------------------------
#  System preferences
# ---------------------------------------------
# Set locale to English (US) with UTF-8 encoding
export LANG=en_US.UTF-8

# For Sway Compatibility:
export XDG_SESSION_TYPE=wayland
export QT_QPA_PLATFORM=wayland


# Preferred Editor per environment
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='nano'
else
  export EDITOR='nano'
fi

# ---------------------------------------------
#  Dev Stuff
# ---------------------------------------------
# Tool Version Managers & User-Specific Bins should generally come first
# And after it, Language-Specific Environment Variables and their Binaries
# Then the various SDKs

# fnm (Fast Node Manager) setup
export FNM_DIR="$HOME/.local/share/fnm"

# fnm setup
if [[ -d "$FNM_DIR" ]]; then
  export PATH="$FNM_DIR:$PATH"
  eval "$(fnm env --use-on-cd --shell zsh)"
fi


# pnpm  
# Might have to set: pnpm config set global-bin-dir "$HOME/.local/share/pnpm"
export PNPM_HOME="$HOME/.local/share/pnpm"

# pnpm
export PNPM_HOME='/home/kumar/.local/share/pnpm'
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end


# Android SDKs
export ANDROID_HOME="$HOME/Android/Sdk"

# Go
export GOROOT="/usr/local/go"
export GOPATH="$HOME/go"
export GOBIN="$GOPATH/bin"
export GOPROXY="https://proxy.golang.org,direct"


# Rust
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Deno
[ -f "$HOME/.deno/env" ] && . "$HOME/.deno/env"


# uv 'dev-tools' virtual environment's binaries
#[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env" 
#export PATH="$HOME/.venvs/dev-tools/bin:$PATH"

# SDKMAN! (must stay at the bottom)
export SDKMAN_DIR="$HOME/.sdkman"

# ---------------------------------------------
# PATH SETUP:

# Reset PATH to a clean system baseline first
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin"

# Basic Static PATH construction i.e. No $(...) or dynamic commands here
typeset -U path PATH
path=(
  "$HOME/.local/bin"
  # PNPM
  "$PNPM_HOME"
  # Go
  "$GOROOT/bin" 
  "$GOBIN"
  # Lua
  "$HOME/.luarocks/bin"
  # uv virtual env.
  "$HOME/.venv-global/my-dev/bin"
  # Android: tools, emulator, studio
  "$ANDROID_HOME/emulator" 
  "$ANDROID_HOME/platform-tools" 
  "$HOME/.local/share/JetBrains/Toolbox/apps/android-studio/bin"
  # Flutter
  "$HOME/FlutterSdk/flutter/bin"
  "$HOME/FlutterSdk/flutter/bin"
  # Append all above to existing PATH
  $path
)
export PATH

