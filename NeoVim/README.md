# NeoVim <img alt="NeoVim" src="../assets/neovim.svg" height="28">

- [NeoVim ](#neovim-)
  - [Install Lua and LuaRocks (optional) ](#install-lua-and-luarocks-optional-)
    - [Install `lua` and it's development headers](#install-lua-and-its-development-headers)
    - [Install LuaRocks](#install-luarocks)
  - [Install NeoVim ](#install-neovim-)
    - [Build Neovim from source (recommended)](#build-neovim-from-source-recommended)
    - [Upgrading NeoVim from source](#upgrading-neovim-from-source)
  - [Install LazyVim ](#install-lazyvim-)

---

## Install Lua and LuaRocks (optional) <img alt="Lua" src="../assets/lua.svg"  height="25">

> **Note:** NeoVim bundles its own built-in Lua runtime **LuaJIT**, so **neither system `lua` nor `luarocks` is required** for NeoVim or LazyVim. Only follow this section if you need standalone Lua development on your system or use _certain plugins_ that explicitly requires LuaRocks.

If you **skip** this section, disable LuaRocks checks in your `lazy.nvim` config (`lua/config/lazy.lua`) to prevent `:checkhealth` warnings:

```lua
require("lazy").setup({
  -- ... your other config
  rocks = { enabled = false },
})
```

These are the steps to set up `lua` and `luarocks` (the package manager for Lua modules):

### Install `lua` and it's development headers

- Check if `lua` and its development headers are installed:

  ```sh
  # Check installed lua version (if any)
  lua -v
  # Check if development headers are available
  plocate lua.h
  # If installed, output should mention files like: "/usr/include/lua.h", "/usr/include/lua.hpp"
  ```

- If not installed, install `lua` as below. The Ubuntu command is referred from [this guide](https://innovativeinnovation.github.io/ubuntu-setup/lua/). Then, verify that `lua` is installed as shown in earlier step

  > On **Fedora**, the default `lua` package tracks newer Lua releases such as **Lua 5.5**, which breaks older LuaRocks versions so you might have to install the `compat-lua` packages

  ```sh
  # For Ubuntu/Debian (apt)
  sudo apt install -y lua5.4 liblua5.4-dev
  # For Fedora (dnf)
  sudo dnf install -y lua lua-devel   # OR "compat-lua" "compat-lua-devel"
  sudo updatedb
  ```

### Install LuaRocks

Following the [LuaRocks install guide](https://luarocks.org/#quick-start):

- Download the tarball (it's like zip folder for Linux). Extract it's contents and `cd` into that folder:

  ```sh
  # Download the tarball in "~/Downloads"
  cd ~/Downloads
  wget https://luarocks.org/releases/luarocks-3.13.0.tar.gz
  # Extract tarball into your desired storage location
  tar -zxpf luarocks-*.tar.gz -C ~/
  # Go into the extracted folder location
  cd ~/luarocks-3.13.0
  ```

- Run the configuration script:

  ```sh
  # View optional arguments if needed
  ./configure --help
  # Run the script
  ./configure
  # If above run fails, specify the lua version and header file directory as arguments
  ./configure --lua-version=5.4 --with-lua-include=/usr/include
  ```

  It's output would look something like below:

  ```txt
  Configuring LuaRocks version 3.13.0...

  Lua interpreter found: /usr/bin/lua
  Checking if /usr/bin/lua is Lua version 5.4... yes
  lua.h found: /usr/include/lua.h
  unzip found in PATH: /usr/bin

  Done configuring.

  LuaRocks will be installed at......: /usr/local
  LuaRocks will install rocks at.....: /usr/local
  LuaRocks configuration directory...: /usr/local/etc/luarocks
  Using Lua from.....................: /usr
  Lua include directory..............: /usr/include

  * Type make and make install:
    to install to /usr/local as usual.
  * Type make bootstrap:
    to install LuaRocks into /usr/local as a rock.
  ```

- Build from the source code and install:

  ```sh
  make && sudo make install
  ```

- Test installing a module like `luasocket` (use `--local` to avoid polluting system directories with `sudo`):

  ```sh
  luarocks install --local luasocket
  ```

- Verify that Lua detects the module:

  ```sh
  $ lua
  Lua 5.3.5 Copyright (C) 1994-2018 Lua.org, PUC-Rio
  > require "socket"
  ```

  The output should show a path ending in `socket.lua`. Press `Ctrl d` to exit the interpreter
  - If you get error like `module 'socket' not found`, you need to add LuaRocks paths to your Shell profile (`~/.zshrc` or `~/.bashrc`). Inspect the exact paths first:

    ```sh
    luarocks path
    echo "$PATH"
    echo "$LUA_PATH"
    echo "$LUA_CPATH"
    ```

  - Append the paths from output into yuor shell profile:
  - Only append the `luarocks` specific entries to your existing `PATH`. Copy `LUA_PATH`, `LUA_CPATH` as-it-is. So finally, the lines to add in your shell profile file (`~/.zshrc` or `~/.bashrc`) would be like:

    ```sh
    export PATH="$PATH:$HOME/.luarocks/bin:/usr/local/bin"
    export LUA_PATH="\$LUA_PATH;$HOME/.luarocks/share/lua/5.4/?.lua;$HOME/.luarocks/share/lua/5.4/?/init.lua;/usr/local/share/lua/5.4/?.lua;/usr/local/share/lua/5.4/?/init.lua;;"
    export LUA_CPATH="$LUA_CPATH;$HOME/.luarocks/lib/lua/5.4/?.so;/usr/local/lib/lua/5.4/?.so;;"
    ```

---

## Install NeoVim <img alt="NeoVim" src="../assets/neovim.svg"  height="25">

From the [Linux section of their Installation](https://github.com/neovim/neovim/blob/master/INSTALL.md#linux):

You can install `neovim` package via your distro's **package manager**, but it is often NOT the latest version:

```sh
# Ubuntu (apt)
sudo apt install -y neovim
# Fedora (dnf)
sudo dnf install -y neovim python3-neovim
```

### Build Neovim from source (recommended)

This is the recommended way if you want the **latest** updated version. As referred from NeoVim repo's [`BUILD.md` instructions](https://github.com/neovim/neovim/blob/master/BUILD.md):

- Install the pre-requisites for building:

  ```sh
  # For Debian/Ubuntu
  sudo apt-get install ninja-build gettext cmake curl build-essential git
  # For Fedora/RHEL
  sudo dnf -y install ninja-build cmake gcc make gettext curl glibc-gconv-extra git
  ```

- Clone the [neovim repo](https://github.com/neovim/neovim) into your desired location to obtain the source code. Switch into the latest tagged `stable` or a certain `release-` branch. The maintainers keep updating the `nightly` and `stable` tags periodically so you might have to force-fetch them

  ```sh
  # Obtain source code
  cd ~
  git clone https://github.com/neovim/neovim
  cd neovim
  # Fetch latest branches/tags and switch into "stable" (or "release-XX")
  git fetch --all --tags --force
  git checkout stable # or release-0.12
  ```

- Build and install the NeoVim binary from that branch's source code:

  ```sh
  # Build step (Release build with Debug-info preserved)
  make CMAKE_BUILD_TYPE=RelWithDebInfo

  # Install step for Ubuntu/Debian
  cd build && cpack -G DEB && sudo dpkg -i nvim-linux-x86_64.deb
  # Install step for other distros:
  sudo make install
  ```

### Upgrading NeoVim from source

Always check [breaking changes](https://neovim.io/doc/user/news/#news-breaking) of new release before proceeding with the upgrade

- Go into the repo location you had built from. Take pull from GitHub repo to get latest updates in source code:

  ```sh
  cd ~/neovim
  git fetch --all --tags --force
  git checkout stable   # or the "release-XX" branch
  git pull --ff-only
  ```

- Clean and build project similar to before

  ```sh
  # Clean old build's artifacts
  sudo make distclean
  # Build step (same as before)
  make CMAKE_BUILD_TYPE=RelWithDebInfo
  # Install step (same as before)
  cd build && cpack -G DEB && sudo dpkg -i nvim-linux-x86_64.deb  # For Ubuntu/Debian
  sudo make install                                               # For other distros
  ```

---

## Install LazyVim <img alt="LazyVim" src="../assets/lazyvim.svg"  height="25">

As per the [LazyVim Installation docs](http://www.lazyvim.org/installation):

- Back-up your current NeoVim config files:

  ```sh
  # required
  mv ~/.config/nvim{,.bak}
  # optional but recommended
  mv ~/.local/share/nvim{,.bak}
  mv ~/.local/state/nvim{,.bak}
  mv ~/.cache/nvim{,.bak}
  ```

- Clone the [LazyVim starter-kit](https://github.com/LazyVim/starter) repo:

  ```sh
  git clone https://github.com/LazyVim/starter ~/.config/nvim
  ```

- Remove the `.git/` folder, so you can track your own config repo later:

  ```sh
  rm -rf ~/.config/nvim/.git
  ```

- Start NeoVim. LazyVim will initialize and lazy-load all your plugins

  ```sh
  nvim
  ```

- Run `:checkhealth` inside NeoVim to verify plugin and dependency status

> You can refer my NeoVim + LazyVim config files within the `.config/nvim` folder in the config backups
