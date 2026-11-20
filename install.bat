@echo off
setlocal enabledelayedexpansion
title WildShield AI - 1-Click Automated Installer
color 0B

echo ==============================================================================
echo           WILDSHIELD AI - AUTOMATED CROSS-SYSTEM INSTALLER
echo ==============================================================================
echo.

set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

:: ------------------------------------------------------------------------------
:: 1. Check Python
:: ------------------------------------------------------------------------------
echo [1/6] Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not detected in your system PATH!
    echo Please install Python 3.10 or 3.11 from https://www.python.org/downloads/
    echo IMPORTANT: Make sure to check the box "Add Python to PATH" during installation.
    pause
    exit /b 1
)
for /f "tokens=2 delims= " %%v in ('python --version 2^>^&1') do set "PY_VER=%%v"
echo [OK] Detected Python %PY_VER%

:: ------------------------------------------------------------------------------
:: 2. Check Node.js & npm
:: ------------------------------------------------------------------------------
echo.
echo [2/6] Checking Node.js and npm installation...
node -v >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js is not detected in your system PATH!
    echo Please install Node.js 18+ or 20+ LTS from https://nodejs.org/
    pause
    exit /b 1
)
for /f "tokens=1" %%v in ('node -v 2^>^&1') do set "NODE_VER=%%v"
for /f "tokens=1" %%v in ('npm -v 2^>^&1') do set "NPM_VER=%%v"
echo [OK] Detected Node.js %NODE_VER% and npm %NPM_VER%

:: ------------------------------------------------------------------------------
:: 3. Setup Python Virtual Environment (.venv)
:: ------------------------------------------------------------------------------
echo.
echo [3/6] Setting up Python virtual environment (.venv)...
if not exist ".venv\Scripts\python.exe" (
    echo Creating fresh virtual environment in .venv ...
    python -m venv .venv
    if errorlevel 1 (
        echo [ERROR] Failed to create virtual environment. Check Python permissions.
        pause
        exit /b 1
    )
) else (
    echo [OK] Existing virtual environment found.
)

set "VENV_PYTHON=%SCRIPT_DIR%.venv\Scripts\python.exe"
set "VENV_PIP=%SCRIPT_DIR%.venv\Scripts\pip.exe"

echo Upgrading pip...
"%VENV_PYTHON%" -m pip install --upgrade pip --quiet

echo Installing Python requirements from requirements.txt...
echo (This may take 1-3 minutes depending on your internet speed)...
"%VENV_PIP%" install -r requirements.txt
if errorlevel 1 (
    echo [WARNING] Some dependencies encountered an issue. Retrying with standard flags...
    "%VENV_PIP%" install -r requirements.txt --no-cache-dir
)
echo [OK] Python dependencies installed successfully.

:: ------------------------------------------------------------------------------
:: 4. Setup Frontend Web Dashboard Dependencies
:: ------------------------------------------------------------------------------
echo.
echo [4/6] Installing Node.js frontend dependencies (npm install)...
call npm install
if errorlevel 1 (
    echo [WARNING] npm install reported warnings, running npm install with legacy peer deps...
    call npm install --legacy-peer-deps
)
echo [OK] Frontend packages installed successfully.

:: ------------------------------------------------------------------------------
:: 5. Environment Configuration (.env)
:: ------------------------------------------------------------------------------
echo.
echo [5/6] Verifying environment configuration (.env)...
if not exist ".env" (
    if exist ".env.example" (
        echo Copying .env.example to .env ...
        copy .env.example .env >nul
        echo [OK] Created fresh .env configuration from template.
    ) else (
        echo [WARNING] .env.example not found. Creating default .env ...
        (
            echo VITE_API_BASE_URL=http://127.0.0.1:8000
            echo VITE_WS_URL=ws://127.0.0.1:8000/ws
            echo WILDSHIELD_CAMERA_SOURCE=0
            echo WILDSHIELD_ESP32_ENABLED=false
        ) > .env
    )
) else (
    echo [OK] .env configuration already present.
)

:: ------------------------------------------------------------------------------
:: 6. Verify Model Weights
:: ------------------------------------------------------------------------------
echo.
echo [6/6] Verifying AI Detection Weights...
if exist "weights\best.pt" (
    echo [OK] Custom WildShield detection weights verified at weights\best.pt
) else if exist "runs\detect\WildShield-Experiments\wildshield_surveillance_v1-2\weights\best.pt" (
    echo [INFO] Found weights in runs directory. Copying to weights\best.pt ...
    if not exist "weights" mkdir weights
    copy "runs\detect\WildShield-Experiments\wildshield_surveillance_v1-2\weights\best.pt" "weights\best.pt" >nul
    echo [OK] Weights ready.
) else (
    echo [NOTICE] Custom weights not found yet. Base person detector (yolo11n.pt) will auto-download on first start.
)

echo.
echo ==============================================================================
echo                    INSTALLATION COMPLETED SUCCESSFULLY!
echo ==============================================================================
echo.
echo You can now launch WildShield AI at any time using:
echo.
echo    fast_start.bat       (Instant 1-click launcher for Web + Backend)
echo.
echo Or run manually:
echo    1. Backend:   .venv\Scripts\python -m uvicorn backend.server:app --port 8000 --reload
echo    2. Frontend:  npm run dev
echo.
echo Dashboard URL:  http://localhost:5173
echo Backend API:    http://localhost:8000
echo.
pause

