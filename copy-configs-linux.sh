#!/usr/bin/env bash

# Exit on error, undefined vars, and failed piped commands
set -euo pipefail

# ----------------------------------------
# Sources and Destinations:

# Prompt for system type
echo "Select system type:"
echo "1) Ubuntu Laptop"
echo "2) Fedora PC"
read -rp "Enter 1 or 2: " system_choice

# Set Destination root "D" based on prompt result
case "$system_choice" in
1)
	D=./config-files-ubuntu-laptop
	;;
2)
	D=./config-files-fedora-pc
	;;
*)
	echo "Invalid selection! Exiting."
	exit 1
	;;
esac

# Nested folders within Destination root
D_CFG="$D/.config"
D_ETC="$D/etc"

# Sources folders:
S="$HOME"
S_CFG="$HOME/.config"
S_LOC="$HOME/.local/share"
S_ETC=/etc

# Clean previous destination folder contents and recreate base folders
rm -rf "${D:?}/"
mkdir -p "$D/" "$D_CFG/" "$D_ETC/"

# ----------------------------------------
# Helper function to copy file over
copy_if_file() {
	local src="$1"
	local dst="$2"
	if [[ -f "$src" ]]; then
		cp "$src" "$dst"
	fi
}

# Helper function to sync folder contents via "rsync"
sync_if_dir() {
	local src="$1"
	local dst="$2"
	if [[ -d "$src" ]]; then
		mkdir -p "$dst"
		rsync -a "$src/" "$dst/"
	fi
}

# ----------------------------------------
# For copying Ubuntu-specific stuff
copy_ubuntu() {
	# APT repositories list (enabled ones)
	if [[ -d /etc/apt/sources.list.d ]]; then
		ls -1 /etc/apt/sources.list.d |
			grep -vE '\.(orig|bak|save|distUpgrade)$' |
			awk '/\.disabled$/ {print "[disabled] " $0; next} {print "[enabled]  " $0}' \
				>"$D_ETC/apt-repos.txt"
	fi

	# List of manually installed packages
	if command -v apt-mark >/dev/null 2>&1; then
		apt-mark showmanual | sort -u >"$D_ETC/manual-packages.txt"
	fi
}

# ----------------------------------------
# For copying Fedora-specific stuff
copy_fedora() {
	# DNF config
	copy_if_file "$S_ETC/dnf/dnf.conf" "$D_ETC/"

	# File-system Table (for auto-mounting drives)
	copy_if_file "$S_ETC/fstab" "$D_ETC/"
}

# ----------------------------------------
# For copying common stuff (valid on BOTH systems)
copy_common() {
	# GNOME extensions (only when running inside a GNOME session)
	if [[ "${XDG_CURRENT_DESKTOP:-}" == *GNOME* ]] && command -v gnome-extensions >/dev/null 2>&1; then
		if ext_list=$(gnome-extensions list --enabled 2>/dev/null); then
			printf '%s\n' "$ext_list" >"$D/gnome-shell-extensions.txt"
		fi
	fi

	# ZSH profile
	copy_if_file "$S/.zshenv" "$D/"
	copy_if_file "$S/.zshrc" "$D/"

	# WezTerm terminal config
	copy_if_file "$S/.wezterm.lua" "$D/"

	# Starship prompt config
	copy_if_file "$S_CFG/starship.toml" "$D_CFG/"

	# My user scripts
	sync_if_dir "$S/scripts" "$D/scripts"

	# Git config (global)
	copy_if_file "$S/.gitconfig" "$D/"

	# Tmux config
	copy_if_file "$S/.tmux.conf" "$D/"

	# VLC
	copy_if_file "$S_CFG/vlc/vlcrc" "$D/"

	# Desktop entries of Applications (that were modified):
	local D_APPS="$D/applications"
	local S_APPS="/usr/share/applications"
	mkdir -p "$D_APPS"
	copy_if_file "$S_APPS/org.gnome.Nautilus.desktop" "$D_APPS/"
	copy_if_file "$S_APPS/nemo.desktop" "$D_APPS/"

	# Sway WM stuff ----------------------------------------
	for dir in sway swaynag swaync waybar wofi wireplumber gtk-3.0 gtk-4.0; do
		sync_if_dir "$S_CFG/$dir" "$D_CFG/$dir"
	done

	# VS Code stuff ----------------------------------------
	local S_VSC="$S_CFG/Code/User"
	local D_VSC="$D/vscode"
	if [[ -d "$S_VSC" ]]; then
		mkdir -p "$D_VSC"

		# Settings, Keyboard-shortcuts and User Snippets
		copy_if_file "$S_VSC/settings.json" "$D_VSC/settings.json"
		copy_if_file "$S_VSC/keybindings.json" "$D_VSC/keybindings.json"
		sync_if_dir "$S_VSC/snippets" "$D_VSC/snippets"

		# Saved Project locations in Project Manager
		local PROJ_INFO_DIR="$S_VSC/globalStorage/alefragnani.project-manager"
		copy_if_file "$PROJ_INFO_DIR/projects.json" "$D_VSC/project-manager-fav.json"
		copy_if_file "$PROJ_INFO_DIR/projects_cache_git.json" "$D_VSC/project-manager.json"

		# Extensions list (assuming "code" command works)
		code --list-extensions >"$D_VSC/extensions.txt"
	fi

	# NeoVim ----------------------------------------
	local S_VIM="$S_CFG/nvim"
	local D_VIM="$D_CFG/nvim"
	if [[ -d "$S_VIM" ]]; then
		mkdir -p "$D_VIM"
		copy_if_file "$S_VIM/init.lua" "$D_VIM/init.lua"
		copy_if_file "$S_VIM/stylua.toml" "$D_VIM/stylua.toml"
		sync_if_dir "$S_VIM/lua" "$D_VIM/lua"
	fi

	# C/C++ Formatting ----------------------------------------
	if command -v clang-format >/dev/null 2>&1; then
		mkdir -p "$D/cpp"
		clang-format --style=Google --dump-config >"$D/cpp/.clang-format-google"
		clang-format --style=LLVM --dump-config >"$D/cpp/.clang-format-llvm"
		copy_if_file "$S/Desktop/Dev/code-journal/.playground/cpp/.clang-format" "$D/cpp/.clang-format"
	fi

	# Fonts list ----------------------------------------
	local S_FONT="$S_LOC/fonts"
	if [[ -d "$S_FONT" ]]; then
		mkdir -p "$D/fonts"
		# Manually downloaded fonts
		find "$S_FONT" -mindepth 1 -maxdepth 1 -type d ! -name 'Google Fonts' -printf '%f\n' >"$D/fonts/font-names.txt"
		# Google fonts
		if [[ -d "$S_FONT/Google Fonts" ]]; then
			find "$S_FONT/Google Fonts" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' >"$D/fonts/font-names-google.txt"
		fi
	fi
}

# ----------------------------------------
# RUN copy steps applicable for respective system:
case "$system_choice" in
1)
	copy_ubuntu
	;;
2)
	copy_fedora
	;;
esac

copy_common

echo "Done! Exported configs to: $D"

# -----------------------------------------------------------------------------------------
# TODO: CHECK REMAINING

# # FIREFOX -------------------------------------
# mkdir -p $DEST/firefox

# firefoxProfileName=b7z5gvrc.default-release # laptop
# #firefoxProfileName=40rdv56b.default-release-1728120512299 # pc

# # Firefox profile folder (replace with your own respective profile folder)
# firefoxProfileFolder=$HOME/.mozilla/firefox/$firefoxProfileName

# # Firefox extensions i.e add-ons:
# jq -r '.addons[] | select(.defaultLocale != null) | "\(.defaultLocale.name) by \(.defaultLocale.creator)"' $firefoxProfileFolder/extensions.json >$DEST/firefox/extensions.txt

# # Firefox Bookmarks latest backup:
# # Delete previous saved backup file
# rm $DEST/firefox/bookmarks-*
# bookmarkBackups=$firefoxProfileFolder/bookmarkbackups
# latestBookmarkBackup=$(ls -t $bookmarkBackups/*.jsonlz4 | head -n 1)
# cp $latestBookmarkBackup $DEST/firefox/
# # Assuming you've turned "browser.bookmarks.autoExportHTML" as true in "about:config"
# cp $firefoxProfileFolder/bookmarks.html $DEST/firefox/

# # Cookie exceptions list:
# # Run the SQLite query and save the output to a file
# sqlite3 $firefoxProfileFolder/permissions.sqlite <<EOF >$DEST/firefox/cookie-exceptions.txt
# .mode column
# .headers off
# SELECT origin FROM moz_perms WHERE type='cookie';
# EOF
# # DB is locked when browser is open. So it would error
# if [[ $? -ne 0 ]]; then
#   echo "Failed to save cookie exceptions. Ensure Firefox is closed before running this script"
# fi

# # Simple Tab Groups (latest backup of open tabs):
# # Delete previous saved backup file
# rm $DEST/firefox/auto-stg-backup*.json
# latestStgFolder=$(ls -d $HOME/Downloads/STG-backups-* | sort -V | tail -n 1)
# latestStgBackup=$(ls "$latestStgFolder"/auto-stg-backup-day-of-month-*@drive4ik.json | sort -V | tail -n 1)
# cp $latestStgBackup $DEST/firefox/

# # Android Studio --------------------------------------

# # Find the latest Android Studio config dir
# studioDir=$(ls -d $HOME/.config/Google/AndroidStudio* | sort -V | tail -n 1)
# studioDirName=$(basename "$studioDir")
# echo "Detected latest Android Studio directory: $studioDirName"
# mkdir -p $DEST/AndroidStudio/$studioDirName

# # Define relevant subfolders to back up
# relevantStudioFolders=(options codestyles keymaps)
# # Copy only the relevant folders, preserving structure
# for folder in "${relevantStudioFolders[@]}"; do
#   if [ -d "$studioDir/$folder" ]; then
#     mkdir -p "$DEST/AndroidStudio/$studioDirName/$folder"
#     cp -r "$studioDir/$folder/"* "$DEST/AndroidStudio/$studioDirName/$folder/"
#   fi
# done

# #  Manual Exports  -------------------------------------------

# # touch $DEST/firefox/tabliss.json
# # touch $DEST/firefox/ublock-filters.txt

# echo "Need to manually export these configs:"
# echo "  - Tabliss settings"
# echo "  - UBlock filters"
