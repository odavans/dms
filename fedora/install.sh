#!/bin/bash

REPO_DIR="$HOME/.local/share/dms"

mkdir -p "$(dirname "$REPO_DIR")"

git clone https://github.com/odavans/dms.git "$REPO_DIR"

cd "$REPO_DIR/fedora"

sudo -v

sudo bash repo.sh

sudo bash pkgs.sh

sudo bash sudo.sh

bash user.sh

bash flatpak.sh

cd ~

rm -rf "$REPO_DIR"
