#!/usr/bin/env bash
set -uo pipefail
LOG="logs/debug-latest.log"
mkdir -p "$(dirname "$LOG")"
ts() { date "+%Y-%m-%d %H:%M:%S"; }
echo "[$(ts)] self-debug start" >> "$LOG"
if [ -f CMakeLists.txt ]; then
  echo "[$(ts)] PASS CMake present" >> "$LOG"
elif [ -f package.json ]; then
  echo "[$(ts)] PASS Node project" >> "$LOG"
elif [ -f pyproject.toml ]; then
  echo "[$(ts)] PASS Python project" >> "$LOG"
elif find . -maxdepth 2 -name "*.py" | grep -q .; then
  echo "[$(ts)] PASS Python files detected" >> "$LOG"
else
  echo "[$(ts)] FAIL no recognizable project files" >> "$LOG"
fi
echo "[$(ts)] self-debug end" >> "$LOG"
