#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
BACKUP_DIR="${HOME}/.config/gnome-customization-backup"

mkdir -p "${BACKUP_DIR}" "${HOME}/.config/conky/Gotham" "${HOME}/.config/autostart"
dconf dump /org/gnome/shell/extensions/blur-my-shell/ > "${BACKUP_DIR}/blur-my-shell.ini"
dconf dump /org/gnome/shell/extensions/dash-to-dock/ > "${BACKUP_DIR}/dash-to-dock.ini"
dconf dump /org/gnome/shell/extensions/dash-to-panel/ > "${BACKUP_DIR}/dash-to-panel.ini"

sudo dnf install -y conky julietaula-montserrat-fonts git
install -m 0644 "${ROOT_DIR}/conky/gotham-classic.conf" "${HOME}/.config/conky/Gotham/gotham-classic.conf"
install -m 0755 "${ROOT_DIR}/conky/start.sh" "${HOME}/.config/conky/Gotham/start.sh"
install -m 0644 "${ROOT_DIR}/conky/conky-gotham.desktop" "${HOME}/.config/autostart/conky-gotham.desktop"

dconf load /org/gnome/shell/extensions/blur-my-shell/ < "${ROOT_DIR}/extensions/blur-my-shell.ini"
dconf load /org/gnome/shell/extensions/dash-to-panel/ < "${ROOT_DIR}/extensions/dash-to-panel.ini"
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface icon-theme Reversal-orange-dark

printf '%s\n' 'Configuração aplicada. Saia e entre novamente no GNOME para recarregar as extensões.'
