#!/bin/bash

AUR_PKGS=(
    brave-bin
    heroic-games-launcher-bin
    limine-mkinitcpio-hook
    nautilus-open-any-terminal
    payload-dumper-go-bin
    protonup-qt
    rustdesk-bin
    shelly-bin
)

paru -S --noconfirm --needed "${AUR_PKGS[@]}"
