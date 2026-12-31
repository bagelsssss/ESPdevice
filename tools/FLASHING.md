# Flashing the keypad without the Arduino IDE

1. On GitHub open **Actions > firmware > Run workflow** (or just push a change in `firmware/`).
2. When it finishes, download the **ESPdevice-firmware** artifact and unzip it. It has
   `ESPdevice.ino.merged.bin`, `flash.bat` and `flash.sh`.
3. Quit ESPdevice (tray icon > Quit), plug in the keypad, then double-click `flash.bat`. Python is not needed: the artifact includes `esptool\esptool.exe` (keep that folder next to `flash.bat`).
4. If it can't connect, hold BOOT while it says "Connecting...", or pass the port: `flash.bat ESPdevice.ino.merged.bin COM3`.

Built for the generic ESP32 Dev Module (ESP32-WROOM-32) with ESP32 core 3.0.7.
