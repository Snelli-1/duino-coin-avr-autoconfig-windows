@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul

rem The V2 tool folder sits inside the official miner package root.
set "V2_DIR=%~dp0"
for %%I in ("%V2_DIR%..") do set "PACKAGE_ROOT=%%~fI"
set "MINER_DIR=%PACKAGE_ROOT%\Duino-Coin AVR Miner 4.3"
set "PS_SCRIPT=%V2_DIR%Update-DuinoPorts.ps1"
set "SETUP_FILE=%V2_DIR%Setup_Settings.txt"
set "SETUP_TEMPLATE=%V2_DIR%Setup_Settings.example.txt"
set "SHORTCUT_SCRIPT=%V2_DIR%Create-AVR-Miner-Shortcut.ps1"

if not exist "%PS_SCRIPT%" (
  echo HIBA: Nem talalhato: "%PS_SCRIPT%"
  pause
  exit /b 30
)
if not exist "%SHORTCUT_SCRIPT%" (
  echo ERROR: Shortcut helper not found: "%SHORTCUT_SCRIPT%"
  pause
  exit /b 33
)
if not exist "%SETUP_FILE%" (
  if not exist "%SETUP_TEMPLATE%" (
    echo ERROR: Settings template not found: "%SETUP_TEMPLATE%"
    pause
    exit /b 34
  )
  copy /Y "%SETUP_TEMPLATE%" "%SETUP_FILE%" >nul
  if errorlevel 1 (
    echo ERROR: Could not create "%SETUP_FILE%"
    pause
    exit /b 35
  )
  echo Created "%SETUP_FILE%" from the example.
  echo Edit username and mining_key, then run this launcher again.
  pause
  exit /b 31
)
if not exist "%MINER_DIR%\" (
  echo HIBA: Nem talalhato a miner mappa: "%MINER_DIR%"
  echo.
  echo Elvart szerkezet:
  echo   [PACKAGE ROOT]\V2\Start-AVR-Miner.bat
  echo   [PACKAGE ROOT]\V2\Update-DuinoPorts.ps1
  echo   [PACKAGE ROOT]\V2\Setup_Settings.txt
  echo   [PACKAGE ROOT]\Duino-Coin AVR Miner 4.3\
  pause
  exit /b 32
)

powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%PS_SCRIPT%" -MinerDir "%MINER_DIR%" -SetupFile "%SETUP_FILE%" %*
set "RC=%ERRORLEVEL%"

if "%RC%"=="0" (
  powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%SHORTCUT_SCRIPT%"
  if errorlevel 1 echo WARNING: Could not create the Start AVR Miner shortcut.
)

echo.
if "%RC%"=="0" echo KESZ: A Settings.cfg frissult; a kulcs es a CRLF formatum ellenorizve.
if not "%RC%"=="0" echo HIBA: A frissites nem sikerult. Hibakod: %RC%
pause
exit /b %RC%
