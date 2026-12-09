#!/bin/bash

cd ~

#sudo pacman -S --needed --noconfirm spice-vdagent wl-clipboard cargo
sudo dnf install -y spice-vdagent wl-clipboard cargo
sudo systemctl start spice-vdagentd

git clone https://github.com/v-dermichev/wayland-vdagent
cd wayland-vdagent
cargo build --release
sudo cp target/release/wayland-vdagent /usr/local/bin/

mkdir -p ~/.config/labwc
echo "wayland-vdagent &" >> ~/.config/labwc/autostart

cd ..
rm -rf wayland-vdagent
