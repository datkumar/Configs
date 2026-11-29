# ~/.zshenv – for persistent env setup, loads even in scripts
# Loads before login shells

# ---------------------------------------------
#  System preferences
# ---------------------------------------------
# Set locale to English (US) with UTF-8 encoding
export LANG=en_US.UTF-8

# For Sway Compatibility:
export XDG_SESSION_TYPE=wayland
# export QT_QPA_PLATFORM=wayland
export QT_QPA_PLATFORM=xcb


# Preferred Editor per environment
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='nano'
else
  export EDITOR='nano'
fi

# ---------------------------------------------
#  Dev Stuff
# ---------------------------------------------
# fnm (Fast Node Manager) directory
export FNM_DIR="$HOME/.local/share/fnm"
# Run "fnm install --lts" and "fnm use lts-latest" now-n-then to keep Node version updated

# pnpm directory
# Might have to set: pnpm config set global-bin-dir "$HOME/.local/share/pnpm"
export PNPM_HOME="$HOME/.local/share/pnpm"

# Go
export GOROOT="/usr/local/go"
export GOPATH="$HOME/go"
export GOBIN="$GOPATH/bin"
export GOPROXY="https://proxy.golang.org,direct"

# Android SDKs
export ANDROID_HOME="$HOME/Android/Sdk"

# SDKMAN! directory
export SDKMAN_DIR="$HOME/.sdkman"

# Rust (cargo)
[ -f "HOME/.cargo/env" ] && . "HOME/.cargo/env"

# Deno
[ -f "HOME/.deno/env" ] && . "HOME/.deno/env"


##uv 'dev-tools' virtual environment's binaries
#[ -f "HOME/.local/bin/env"]&&."HOME/.local/bin/env" 
#export PATH="HOME/.venvs/dev-tools/bin:PATH"

# ---------------------------------------------
# Single clean PATH construction:

# Reset PATH to a clean system baseline first
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin"

# Basic Static PATH construction i.e. No $(...) or dynamic commands here
typeset -U path PATH
path=(
  # User's local binaries
  "$HOME/.local/bin"
  # PNPM binary and packages
  "$PNPM_HOME/bin"
  "$PNPM_HOME"
  # FNM default "node" installation location
  "$FNM_DIR/aliases/default/bin"
  # Go
  "$GOROOT/bin" 
  "$GOBIN"
  # Rust
  "$HOME/.cargo/bin"
  # uv 'dev-tools' virtual environment's binaries
  "$HOME/.venv-global/my-dev/bin"
  # Android Emulator, Platform tools, Android Studio
  "$ANDROID_HOME/emulator" 
  "$ANDROID_HOME/platform-tools" 
  "$HOME/.local/share/JetBrains/Toolbox/apps/android-studio/bin"
  # Flutter
  "$HOME/FlutterSdk/flutter/bin"
  # Append all above to existing PATH
  $path
)
export PATH

# ---------------------------------------------
# Dynamic Tool Managers (After PATH is set)
# ---------------------------------------------


