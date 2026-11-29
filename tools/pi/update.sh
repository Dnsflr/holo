#!/usr/bin/env bash
# Aktualizacja Holo do najnowszej wersji z GitHuba i restart programu.
#   ssh holo@holo.local ~/holo/tools/pi/update.sh
set -euo pipefail
DIR="$(cd "$(dirname "$0")/../.." && pwd)"
git -C "$DIR" pull --ff-only
"$DIR/.venv/bin/pip" install --quiet -r "$DIR/requirements.txt"
chmod +x "$DIR/tools/pi/"*.sh
# holo-start.sh uruchomi program ponownie (już w nowej wersji).
pkill -f "python -m holo" && echo "Program zrestartowany." || echo "Program nie działał – wystartuje po restarcie Pi."
