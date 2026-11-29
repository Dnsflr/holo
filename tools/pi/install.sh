#!/usr/bin/env bash
# Instalacja Holo na Raspberry Pi (Raspberry Pi OS 64-bit z pulpitem).
# Można uruchamiać wielokrotnie – za każdym razem doprowadza wszystko do porządku.
#   bash <(curl -fsSL https://raw.githubusercontent.com/Dnsflr/holo/main/tools/pi/install.sh)
# albo, gdy repozytorium już jest:  ~/holo/tools/pi/install.sh
set -euo pipefail

REPO="https://github.com/Dnsflr/holo.git"
DIR="$HOME/holo"

echo "==> 1/5 Aktualizacja systemu (to może potrwać kilkanaście minut)"
sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get -y full-upgrade
sudo apt-get install -y git python3-venv

echo "==> 2/5 Pobieranie programu"
if [ -d "$DIR/.git" ]; then
    git -C "$DIR" pull --ff-only
else
    git clone "$REPO" "$DIR"
fi

echo "==> 3/5 Środowisko Pythona (pygame-ce, numpy)"
python3 -m venv "$DIR/.venv"
"$DIR/.venv/bin/pip" install --quiet --upgrade pip
"$DIR/.venv/bin/pip" install --quiet -r "$DIR/requirements.txt" -r "$DIR/requirements-dev.txt"

echo "==> 4/5 Autostart po włączeniu Pi"
mkdir -p "$HOME/.config/holo" "$HOME/.config/autostart"
[ -f "$HOME/.config/holo/options" ] || cp "$DIR/tools/pi/options.default" "$HOME/.config/holo/options"
sed "s|@HOLO_DIR@|$DIR|g" "$DIR/tools/pi/holo.desktop" > "$HOME/.config/autostart/holo.desktop"
chmod +x "$DIR/tools/pi/"*.sh

echo "==> 5/5 Ustawienia systemu: logowanie do pulpitu bez hasła, bez wygaszania ekranu"
sudo raspi-config nonint do_boot_behaviour B4
sudo raspi-config nonint do_blanking 1

echo
echo "Gotowe. Uruchom Pi ponownie (sudo reboot) – Holo wystartuje samo."
echo "Opcje programu zmieniasz w pliku ~/.config/holo/options"
