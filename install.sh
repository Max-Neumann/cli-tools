#!/bin/bash

# ==============================================================================
# Universal Installer for all CLI tools in this repository
# ==============================================================================

PREFIX="/usr/local"
BIN_DIR="$PREFIX/bin"
MAN_DIR="$PREFIX/share/man/man1"

echo "Installing CLI tools to $PREFIX..."

# Ensure target directories exist
sudo mkdir -p "$BIN_DIR" "$MAN_DIR"

INSTALLED_COUNT=0

# Loop through every tool directory containing a bin/ folder
for tool_dir in */; do
    tool_name="${tool_dir%/}"
    if [ -d "${tool_name}/bin" ]; then
        for script in "${tool_name}/bin/"*; do
            [ -f "$script" ] || continue
            script_name=$(basename "$script")
            echo " -> Installing binary: $script_name"
            sudo install -Dm755 "$script" "$BIN_DIR/$script_name"
            ((INSTALLED_COUNT++))
        done
    fi

    if [ -d "${tool_name}/man" ]; then
        for manpage in "${tool_name}/man/"*.1; do
            [ -f "$manpage" ] || continue
            man_name=$(basename "$manpage")
            echo " -> Installing manpage: $man_name"
            sudo install -Dm644 "$manpage" "$MAN_DIR/$man_name"
            sudo gzip -f "$MAN_DIR/$man_name"
        done
    fi
done

if command -v mandb >/dev/null 2>&1; then
    echo "Updating man database..."
    sudo mandb -q
fi

echo "Done! Successfully installed $INSTALLED_COUNT tool(s)."
