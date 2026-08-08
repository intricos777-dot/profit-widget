#!/usr/bin/env bash
set -uo pipefail
LOG="/home/sin/.hermes/logs/bde-self-debug.log"
mkdir -p "$(dirname "$LOG")"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] self-debug $repo start" >> "$LOG"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] self-debug $repo end" >> "$LOG"
