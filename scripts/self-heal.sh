#!/usr/bin/env bash
set -uo pipefail
LOG="/home/sin/.hermes/logs/bde-self-heal.log"
mkdir -p "$(dirname "$LOG")"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] self-heal $repo start" >> "$LOG"
# Local repo integrity
[ -f COPYRIGHT.txt ] || echo "MISSING COPYRIGHT" >> "$LOG"
[ -f configs/bde-policy.json ] || echo "MISSING bde-policy" >> "$LOG"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] self-heal $repo end" >> "$LOG"
