@echo off
set PORT=8877
cd /d "%~dp0"

echo Starting Apple Music Charts server...
echo Port: %PORT%

REM Try Python 3
python -m http.server %PORT% 2>nul
if %errorlevel% equ 0 goto :done

REM Try python3 (some systems)
python3 -m http.server %PORT% 2>nul
if %errorlevel% equ 0 goto :done

echo ERROR: Python 3 not found. Please install Python 3.
pause
exit /b 1

:done
pause
