#!/bin/bash
set -e

REPO_URL="https://github.com/odavans/dms.git"
REPO_DIR="$HOME/.local/share/dms"

rm -rf "$REPO_DIR"
mkdir -p "$(dirname "$REPO_DIR")"

git clone "$REPO_URL" "$REPO_DIR"
cd "$REPO_DIR/arch"

sudo -v
while true; do sudo -n true; sleep 60; kill -0 "$$" || exit; done 2>/dev/null &

sudo bash tweaks.sh
sudo bash pkgs.sh
bash paru.sh
bash aur_pkgs.sh
sudo bash sudo.sh
bash user.sh

cd ~
rm -rf "$REPO_DIR"
