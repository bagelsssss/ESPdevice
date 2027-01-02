#!/usr/bin/env bash
# Usage: ./flash.sh [firmware.bin] [/dev/ttyUSB0]
set -e
cd "$(dirname "$0")"
BIN="${1:-ESPdevice.ino.merged.bin}"
[ -f "$BIN" ] || { echo "Cannot find $BIN"; exit 1; }
PORT=()
[ -n "$2" ] && PORT=(--port "$2")
if ! python3 -m esptool version >/dev/null 2>&1; then
  echo "Installing esptool..."
  python3 -m pip install --user --break-system-packages esptool
fi
echo "Quit ESPdevice first (it holds the serial port)."
python3 -m esptool --chip esp32 "${PORT[@]}" --baud 460800 write_flash 0x0 "$BIN"
echo "Done. Start ESPdevice again."
