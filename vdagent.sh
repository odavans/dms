#!/bin/bash
set -e

if command -v pacman >/dev/null; then
  sudo pacman -S --needed --noconfirm spice-vdagent wl-clipboard cargo base-devel git
elif command -v dnf >/dev/null; then
  sudo dnf install -y spice-vdagent wl-clipboard cargo
fi

sudo systemctl enable --now spice-vdagentd

cd ~

git clone https://github.com/v-dermichev/wayland-vdagent
cd wayland-vdagent
cargo build --release
sudo cp target/release/wayland-vdagent /usr/local/bin/

install -Dm644 contrib/wayland-vdagent.service ~/.config/systemd/user/wayland-vdagent.service
systemctl --user daemon-reload
systemctl --user enable wayland-vdagent.service

cd ..
rm -rf wayland-vdagent
