#!/bin/bash

REPO_DIR="$HOME/.local/share/postinstall"

mkdir -p "$(dirname "$REPO_DIR")"

git clone https://github.com/odavans/dms.git "$REPO_DIR"

cd "$REPO_DIR/arch"

sudo -v

sudo bash tweaks.sh

sudo bash pkgs.sh

bash paru.sh

bash aur_pkgs.sh

sudo bash sudo.sh

bash user.sh

cd ~

rm -rf "$REPO_DIR"
