@echo off
cd /d "%~dp0"
if exist ".venv\Scripts\python.exe" (
    ".venv\Scripts\python.exe" main.py
    exit /b
)
where py >nul 2>nul
if not errorlevel 1 (
    py -3 main.py
    exit /b
)
where python >nul 2>nul
if not errorlevel 1 (
    python main.py
    exit /b
)
echo Python 3.9 or newer is required.
pause
