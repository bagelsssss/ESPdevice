@echo off
setlocal
cd /d "%~dp0"
rem Usage: flash.bat [firmware.bin] [COMx]
rem   Uses esptool\esptool.exe from the download if present, so Python is NOT needed.

set "BIN=%~1"
if "%BIN%"=="" set "BIN=ESPdevice.ino.merged.bin"
if not exist "%BIN%" goto nobin

set "PORTARG="
if not "%~2"=="" set "PORTARG=--port %~2"

echo.
echo Close ESPdevice first. Right-click its tray icon and choose Quit. It holds the COM port.
echo Flashing %BIN% ...
echo.

if exist "%~dp0esptool\esptool.exe" goto useexe

rem No bundled esptool.exe, fall back to Python. The Microsoft Store python shortcut does not count.
set "PY="
py -3 --version >nul 2>nul
if not errorlevel 1 set "PY=py -3"
if not defined PY (
  python --version >nul 2>nul
  if not errorlevel 1 set "PY=python"
)
if not defined PY goto nopython

%PY% -m esptool version >nul 2>nul
if errorlevel 1 (
  echo Installing esptool, one time only...
  %PY% -m pip install --user esptool
  if errorlevel 1 goto pipfail
)
%PY% -m esptool --chip esp32 %PORTARG% --baud 460800 write_flash 0x0 "%BIN%"
if errorlevel 1 goto flashfail
goto done

:useexe
"%~dp0esptool\esptool.exe" --chip esp32 %PORTARG% --baud 460800 write_flash 0x0 "%BIN%"
if errorlevel 1 goto flashfail

:done
echo.
echo Done. The keypad restarts by itself. Start ESPdevice again.
pause
exit /b 0

:nobin
echo Cannot find %BIN%. Put ESPdevice.ino.merged.bin next to flash.bat, or drag it onto flash.bat.
pause
exit /b 1

:nopython
echo esptool\esptool.exe is missing and Python is not installed.
echo Download the ESPdevice-firmware artifact again from the Actions page and keep the esptool folder next to flash.bat.
pause
exit /b 1

:pipfail
echo Could not install esptool with pip. Check the error above.
pause
exit /b 1

:flashfail
echo.
echo Flashing failed. Things to try:
echo   1. Make sure ESPdevice is fully closed, and no serial monitor is open.
echo   2. Hold the BOOT button on the ESP32, run this again, and release BOOT once it starts writing.
echo   3. Use a different USB cable. It must carry data, not just power.
echo   4. Name the port:  flash.bat ESPdevice.ino.merged.bin COM3
pause
exit /b 1
