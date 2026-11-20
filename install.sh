#!/usr/bin/env bash
# ==============================================================================
# WildShield AI — Linux & macOS Automated Installer
# ==============================================================================

set -e

echo "=============================================================================="
echo "          WILDSHIELD AI - AUTOMATED CROSS-SYSTEM INSTALLER (UNIX)"
echo "=============================================================================="
echo ""

# 1. Check Python
echo "[1/6] Checking Python installation..."
if command -v python3 &>/dev/null; then
    PY_CMD=python3
elif command -v python &>/dev/null; then
    PY_CMD=python
else
    echo "[ERROR] Python 3 is not installed or not in your PATH."
    echo "Install via: sudo apt install python3 python3-venv python3-pip (Ubuntu/Debian) or brew install python (macOS)"
    exit 1
fi
echo "[OK] Found $($PY_CMD --version)"

# 2. Check Node.js & npm
echo ""
echo "[2/6] Checking Node.js and npm..."
if ! command -v node &>/dev/null || ! command -v npm &>/dev/null; then
    echo "[ERROR] Node.js or npm is not installed."
    echo "Install via: curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash - && sudo apt install -y nodejs"
    exit 1
fi
echo "[OK] Found Node.js $(node -v) and npm $(npm -v)"

# 3. Setup Python Virtual Environment
echo ""
echo "[3/6] Setting up Python virtual environment (.venv)..."
if [ ! -d ".venv" ]; then
    echo "Creating .venv virtual environment..."
    $PY_CMD -m venv .venv
fi
source .venv/bin/activate
pip install --upgrade pip --quiet
echo "Installing Python dependencies from requirements.txt..."
pip install -r requirements.txt
echo "[OK] Python dependencies installed successfully."

# 4. Setup Frontend Web Dashboard Dependencies
echo ""
echo "[4/6] Installing Node.js dependencies (npm install)..."
npm install
echo "[OK] Frontend packages installed."

# 5. Environment Configuration (.env)
echo ""
echo "[5/6] Checking environment configuration (.env)..."
if [ ! -f ".env" ]; then
    if [ -f ".env.example" ]; then
        cp .env.example .env
        echo "[OK] Created .env from template."
    fi
else
    echo "[OK] .env already exists."
fi

# 6. Verify Model Weights
echo ""
echo "[6/6] Verifying AI Detection Weights..."
if [ -f "weights/best.pt" ]; then
    echo "[OK] Custom WildShield detection weights verified at weights/best.pt"
else
    mkdir -p weights
    if [ -f "runs/detect/WildShield-Experiments/wildshield_surveillance_v1-2/weights/best.pt" ]; then
        cp "runs/detect/WildShield-Experiments/wildshield_surveillance_v1-2/weights/best.pt" "weights/best.pt"
        echo "[OK] Copied weights from runs directory."
    else
        echo "[NOTICE] Base model yolo11n.pt will auto-download upon first run."
    fi
fi

echo ""
echo "=============================================================================="
echo "                   INSTALLATION COMPLETED SUCCESSFULLY!"
echo "=============================================================================="
echo ""
echo "To run WildShield AI:"
echo "   Terminal 1 (Backend):  source .venv/bin/activate && uvicorn backend.server:app --port 8000 --reload"
echo "   Terminal 2 (Frontend): npm run dev"
echo ""
echo "Dashboard URL: http://localhost:5173"
echo "Backend API:   http://localhost:8000"
echo ""
