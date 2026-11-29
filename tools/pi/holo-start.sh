#!/usr/bin/env bash
# Uruchamia Holo z opcjami z ~/.config/holo/options.
# Gdy program się wysypie, startuje ponownie po 3 s. Wyjście klawiszem q kończy na dobre.
DIR="$(cd "$(dirname "$0")/../.." && pwd)"
CONF="$HOME/.config/holo"
LOG="$CONF/holo.log"
mkdir -p "$CONF"
# Log nie może rosnąć bez końca.
[ -f "$LOG" ] && [ "$(stat -c %s "$LOG")" -gt 1000000 ] && mv "$LOG" "$LOG.old"
cd "$DIR" || exit 1

while true; do
    OPTS=$(grep -v '^[[:space:]]*#' "$CONF/options" 2>/dev/null | tr '\n' ' ')
    echo "$(date '+%F %T') start: $OPTS" >> "$LOG"
    # shellcheck disable=SC2086  # opcje celowo dzielone na słowa
    "$DIR/.venv/bin/python" -m holo $OPTS >> "$LOG" 2>&1
    code=$?
    echo "$(date '+%F %T') koniec, kod $code" >> "$LOG"
    [ "$code" -eq 0 ] && break
    sleep 3
done
