@echo off
setlocal
cd /d "%~dp0"
rem Usage: flash.bat [firmware.bin] [COMx]
rem   Double-click it with ESPdevice.ino.merged.bin next to it, or pass a COM port as the second argument.

set "BIN=%~1"
if "%BIN%"=="" set "BIN=ESPdevice.ino.merged.bin"
if not exist "%BIN%" goto nobin

set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY where python >nul 2>nul && set "PY=python"
if not defined PY goto nopython

%PY% -m esptool version >nul 2>nul
if errorlevel 1 (
  echo Installing esptool, one time only...
  %PY% -m pip install --user esptool
  if errorlevel 1 goto pipfail
)

set "PORTARG="
if not "%~2"=="" set "PORTARG=--port %~2"

echo.
echo Close ESPdevice first. Right-click its tray icon and choose Quit. It holds the COM port.
echo Flashing %BIN% ...
echo.
%PY% -m esptool --chip esp32 %PORTARG% --baud 460800 write_flash 0x0 "%BIN%"
if errorlevel 1 goto flashfail

echo.
echo Done. The keypad restarts by itself. Start ESPdevice again.
pause
exit /b 0

:nobin
echo Cannot find %BIN%. Put ESPdevice.ino.merged.bin next to flash.bat, or drag it onto flash.bat.
pause
exit /b 1

:nopython
echo Python was not found. Install it from https://www.python.org/downloads/ and tick "Add python.exe to PATH", then run this again.
pause
exit /b 1

:pipfail
echo Could not install esptool. Run:  python -m pip install esptool   and check the error.
pause
exit /b 1

:flashfail
echo.
echo Flashing failed. Things to try:
echo   1. Make sure ESPdevice is fully closed, and no serial monitor is open.
echo   2. Hold the BOOT button on the ESP32, run this again, release BOOT when it says Connecting is done.
echo   3. Use a different USB cable. It must carry data, not just power.
echo   4. Name the port:  flash.bat ESPdevice.ino.merged.bin COM3
pause
exit /b 1
