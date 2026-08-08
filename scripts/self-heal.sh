#!/usr/bin/env bash
set -uo pipefail
LOG="logs/self-heal.log"
mkdir -p "$(dirname "$LOG")"
ts() { date "+%Y-%m-%d %H:%M:%S"; }
echo "[$(ts)] self-heal start" >> "$LOG"
for d in scripts configs tests docs security; do
  [ -d "$d" ] || mkdir -p "$d" && echo "[$(ts)] ensured $d" >> "$LOG"
done
[ -f COPYRIGHT.txt ] || echo "Copyright (c) 2026 Intricos LLC. Private repo." > COPYRIGHT.txt
echo "[$(ts)] self-heal end" >> "$LOG"
