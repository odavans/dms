#!/bin/bash

sudo sed -i 's/^#\?MAKEFLAGS=.*/MAKEFLAGS="-j$(nproc)"/' /etc/makepkg.conf
sudo sed -i 's|^#BUILDDIR=/tmp/makepkg|BUILDDIR=/tmp/makepkg|' /etc/makepkg.conf
sudo sed -i 's/^#\?ParallelDownloads.*/ParallelDownloads = 10/' /etc/pacman.conf

sudo pacman -S --noconfirm --needed base-devel git

cd ~

git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si --noconfirm

cd ..
rm -rf paru
