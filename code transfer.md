# WildShield AI — Complete Project Transfer & Deployment Guide
**Document Name:** `code transfer.md`  
**Target Purpose:** Complete step-by-step instructions to push this project from your current PC to GitHub, clone it onto any new/other computer (Windows, Linux, or macOS), install all dependencies, and launch the full system seamlessly.

---

## Table of Contents
1. [System Architecture Overview](#1-system-architecture-overview)
2. [Prerequisites: Languages & Tools to Download First](#2-prerequisites-languages--tools-to-download-first)
3. [Step 1: Pushing from the Current PC to GitHub](#3-step-1-pushing-from-the-current-pc-to-github)
4. [Step 2: Cloning on the New PC](#4-step-2-cloning-on-the-new-pc)
5. [Step 3: Option A — 1-Click Automated Setup (Recommended)](#5-step-3-option-a--1-click-automated-setup-recommended)
6. [Step 4: Option B — Manual Step-by-Step Installation](#6-step-4-option-b--manual-step-by-step-installation)
7. [Step 5: Verifying AI Model Weights](#7-step-5-verifying-ai-model-weights)
8. [Step 6: Running the System](#8-step-6-running-the-system)
9. [Step 7: Camera & Hardware Integration Guide](#9-step-7-camera--hardware-integration-guide)
10. [Step 8: Comprehensive Troubleshooting & FAQ](#10-step-8-comprehensive-troubleshooting--faq)
11. [Repository Structure Reference](#11-repository-structure-reference)

---

## 1. System Architecture Overview

WildShield AI is a full-stack, edge-computing Digital Twin & Autonomous Wildlife Deterrent System comprising:
- **Backend API & AI Inference Engine:** Python 3.10+, FastAPI, Uvicorn, YOLOv11 (`ultralytics`), OpenCV (`cv2`), and PyTorch.
- **Frontend Command Center:** Node.js (v18+ or v20+), Vite, React 19, TailwindCSS, Chart.js, and Lucide Icons.
- **Persistent Database:** SQLAlchemy ORM with automatic fallback:
  - Primary: Neon Cloud PostgreSQL (configured in `.env`)
  - Standalone Local: SQLite (`wildshield.db`) automatically created if PostgreSQL is unreachable.
- **Hardware Communication:** HTTP / REST / MQTT communication with ESP32 deterrent nodes (sirens, strobe lights, and acoustic audio triggers).

---

## 2. Prerequisites: Languages & Tools to Download First

Before cloning or setting up the code on the new PC, install the following required software:

### 1. Git (Version Control)
- **Download:** [https://git-scm.com/downloads](https://git-scm.com/downloads)
- **Installation Note:** Keep all default options selected during installation.
- **Verification:** Open Command Prompt or Terminal and type:
  ```bash
  git --version
  ```

### 2. Python (Runtime for AI & Backend)
- **Recommended Version:** **Python 3.10.x** or **Python 3.11.x** (64-bit)
- **Download:** [https://www.python.org/downloads/](https://www.python.org/downloads/)
- > [!IMPORTANT]
  > **Crucial Step during Windows Installation:** On the very first installation screen, you **MUST check the box**:  
  > `[X] Add python.exe to PATH` (or `Add Python to PATH`).  
  > If this is not checked, your terminal will not recognize `python` or `pip`.
- **Verification:**
  ```bash
  python --version
  pip --version
  ```

### 3. Node.js & npm (Runtime for Frontend Web Dashboard)
- **Recommended Version:** **Node.js 18.x** or **20.x LTS**
- **Download:** [https://nodejs.org/](https://nodejs.org/) (Choose the "LTS" version).
- **Verification:**
  ```bash
  node -v
  npm -v
  ```

### 4. Code Editor (Optional but Recommended)
- **VS Code:** [https://code.visualstudio.com/](https://code.visualstudio.com/)

---

## 3. Step 1: Pushing from the Current PC to GitHub

Before transferring, ensure all changes, weights, and setup scripts are committed to your GitHub repository.

1. Open your terminal in the project directory (`Wildshield AI digital twin`).
2. Run the following Git commands:
   ```powershell
   # Check modified and untracked files
   git status

   # Stage all updated files (weights, requirements, install scripts, docs)
   git add .

   # Commit changes
   git commit -m "feat: complete turn-key cross-platform setup, weights, and transfer guide"

   # Push to GitHub
   git push origin main
   ```
   *(If your default branch is `master`, use `git push origin master`)*

> [!NOTE]
> **What is safely excluded from GitHub:**  
> The `.gitignore` is pre-configured to exclude the large 2.2GB local SQLite database (`wildshield.db*`), temporary caches (`__pycache__/`, `runs/`), and `node_modules/`.  
> Your custom trained model weights (`weights/best.pt`, ~21MB) are **tracked and included** in Git so the new PC receives them immediately without extra downloading.

---

## 4. Step 2: Cloning on the New PC

On your new computer / laptop:

1. Open **Command Prompt**, **PowerShell**, or **Terminal**.
2. Navigate to the directory where you want to store the project (e.g., Desktop):
   ```bash
   cd Desktop
   ```
3. Clone your GitHub repository:
   ```bash
   git clone https://github.com/aryangithub02/Wildshield-AI-digital-twin.git
   ```
4. Enter the cloned directory:
   ```bash
   cd Wildshield-AI-digital-twin
   ```

---

## 5. Step 3: Option A — 1-Click Automated Setup (Recommended)

We have built automated installation scripts that detect your system, build the virtual environment, install all dependencies, configure `.env`, and verify AI model weights automatically.

### On Windows:
Simply double-click **`install.bat`** in the project folder, or run in PowerShell / CMD:
```cmd
.\install.bat
```

### On Linux or macOS:
Open Terminal, grant execution permissions, and run:
```bash
chmod +x install.sh
./install.sh
```

**What the installer does automatically:**
1. Validates Python (3.10+) and Node.js (18+).
2. Creates an isolated Python virtual environment (`.venv`).
3. Installs all computer vision, YOLOv11, PyTorch, and FastAPI backend packages from `requirements.txt`.
4. Runs `npm install` to download all React dashboard dependencies.
5. Copies `.env.example` to `.env` if `.env` does not exist.
6. Verifies AI weights (`weights/best.pt`).

---

## 6. Step 4: Option B — Manual Step-by-Step Installation

If you prefer to configure everything manually or need complete control over each step:

### Part 1: Python Virtual Environment Setup

1. **Create the virtual environment:**
   ```bash
   python -m venv .venv
   ```

2. **Activate the virtual environment:**
   - **Windows (PowerShell):**
     ```powershell
     # If PowerShell blocks script execution, run this first once:
     Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned

     .\.venv\Scripts\Activate.ps1
     ```
   - **Windows (Command Prompt / CMD):**
     ```cmd
     .venv\Scripts\activate.bat
     ```
   - **Linux / macOS:**
     ```bash
     source .venv/bin/activate
     ```

3. **Upgrade pip:**
   ```bash
   python -m pip install --upgrade pip
   ```

4. **Install Python backend and AI dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

> [!TIP]
> **For NVIDIA GPU Owners (CUDA Acceleration):**  
> If the new PC has an NVIDIA graphics card (RTX / GTX) and you want 60+ FPS inference on GPU, install the CUDA-enabled PyTorch build:  
> ```bash
> pip install torch torchvision --index-url https://download.pytorch.org/whl/cu121
> ```  
> If the PC does not have an NVIDIA GPU, standard PyTorch will run smoothly on CPU.

---

### Part 2: Frontend Web Dashboard Setup

1. In the same project root directory, install Node.js dependencies:
   ```bash
   npm install
   ```

---

### Part 3: Environment Configuration (`.env`)

1. Copy the provided `.env.example` file to create your active `.env`:
   - **Windows (PowerShell / CMD):**
     ```cmd
     copy .env.example .env
     ```
   - **Linux / macOS:**
     ```bash
     cp .env.example .env
     ```

2. Review `.env` in any text editor. Default values:
   ```ini
   # Web UI connection to FastAPI
   VITE_API_BASE_URL=http://127.0.0.1:8000
   VITE_WS_URL=ws://127.0.0.1:8000/ws

   # Camera selection: 0 (default laptop webcam), 1/2 (external USB or OBS Cam)
   WILDSHIELD_CAMERA_SOURCE=0

   # ESP32 Smart Deterrent Siren (false for initial software test)
   WILDSHIELD_ESP32_ENABLED=false
   ```

---

## 7. Step 5: Verifying AI Model Weights

WildShield AI uses two models:
1. **Custom WildShield Edge Detector (`weights/best.pt`):**
   - Trained on 10 priority wildlife and farm animal classes (Wild Boar, Nilgai, Spotted Deer, Cattle, Goat, etc.).
   - Located at: `weights/best.pt`.
   - The backend automatically checks `weights/best.pt`. If found, it loads it automatically.
2. **Generic Security / Human Detector (`yolo11n.pt`):**
   - Used for human detection and boundary perimeter security.
   - Ultralytics will **automatically download** `yolo11n.pt` (~5.6MB) on the very first startup if not already present.

---

## 8. Step 6: Running the System

You can run WildShield AI with one click or manually in two terminals.

### Method 1: Instant Fast Launcher (Windows)
Run:
```cmd
.\fast_start.bat
```
This automatically frees port 8000 if occupied, boots the FastAPI backend, starts the Vite React Web Dashboard, and opens `http://localhost:5173` in your default browser in under 2 seconds.

---

### Method 2: Manual Two-Terminal Launch (Any OS)

#### Terminal 1 — Backend API & AI Surveillance Engine:
```bash
# 1. Activate virtual environment
# Windows:
.\.venv\Scripts\activate
# Linux / macOS:
source .venv/bin/activate

# 2. Start Uvicorn server
uvicorn backend.server:app --host 0.0.0.0 --port 8000 --reload
```

#### Terminal 2 — Web Dashboard Command Center:
```bash
npm run dev
```

---

### Service Endpoints

| Service | URL | Purpose |
| :--- | :--- | :--- |
| **Web Dashboard** | `http://localhost:5173` | Real-time Digital Twin Command Center, 3D Map, Sensor Telemetry |
| **Backend API (Swagger Docs)** | `http://localhost:8000/docs` | Interactive REST API documentation & testing UI |
| **Live Camera AI Stream** | `http://localhost:8000/api/camera/stream` | Low-latency MJPEG video feed with real-time YOLO bounding boxes |
| **System Health Check** | `http://localhost:8000/api/health` | Status of AI models, camera capture service, and database |

---

## 9. Step 7: Camera & Hardware Integration Guide

### 1. Camera Input Sources
In `.env`, configure `WILDSHIELD_CAMERA_SOURCE`:
- **Integrated Webcam:** `WILDSHIELD_CAMERA_SOURCE=0`
- **External USB Camera / OBS Virtual Camera:** `WILDSHIELD_CAMERA_SOURCE=1` or `2`
- **Android / iPhone via DroidCam:**
  - Install DroidCam on your phone and PC.
  - Set `WILDSHIELD_CAMERA_SOURCE=droidcam`
  - Set `WILDSHIELD_DROIDCAM_IP=192.168.1.XX` (phone IP shown in DroidCam app).
- **RTSP IP Camera (V380 Pro / CCTV):**
  - Set `WILDSHIELD_CAMERA_SOURCE=rtsp://admin:password@192.168.1.XX:554/live/ch0`

### 2. ESP32 Smart Deterrent Node
When deploying on a farm or testing with real physical hardware:
1. Connect ESP32 to the same local Wi-Fi / Hotspot as your PC.
2. In `.env`:
   ```ini
   WILDSHIELD_ESP32_ENABLED=true
   WILDSHIELD_ESP32_IP=192.168.137.214   # Replace with actual ESP32 IP
   WILDSHIELD_ESP32_PORT=80
   ```
3. When the AI detects a crop-raider (e.g. Wild Boar with >45% confidence), the backend automatically triggers `http://<ESP32_IP>/deter` to activate the multi-frequency siren and strobe lights.

---

## 10. Step 8: Comprehensive Troubleshooting & FAQ

### Issue 1: `Port 8000 is already in use` (Errno 10048 / `Address already in use`)
- **Cause:** A previous instance of Python or another local server is holding port 8000.
- **Fix (Windows):** Run in PowerShell to terminate the orphaned process:
  ```powershell
  Get-NetTCPConnection -LocalPort 8000 -ErrorAction SilentlyContinue | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force }
  ```
- **Fix (Linux/macOS):**
  ```bash
  kill -9 $(lsof -t -i:8000)
  ```

---

### Issue 2: `python is not recognized as an internal or external command`
- **Cause:** Python was installed without checking "Add Python to PATH".
- **Fix:**
  1. Re-run the Python installer, choose **Modify**, and check **Add Python to environment variables**.
  2. Or manually add `C:\Users\<YourUser>\AppData\Local\Programs\Python\Python311\` and its `Scripts\` subfolder to your Windows User `PATH` environment variable.

---

### Issue 3: PowerShell Script Execution Error (`running scripts is disabled on this system`)
- **Cause:** Windows PowerShell default execution policy blocks unverified local scripts.
- **Fix:** Run this command once in PowerShell:
  ```powershell
  Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
  ```

---

### Issue 4: Linux Headless Server: `ImportError: libGL.so.1: cannot open shared object file`
- **Cause:** Minimal Ubuntu/Debian installs do not include OpenGL graphics libraries used by OpenCV.
- **Fix:**
  ```bash
  sudo apt update
  sudo apt install -y libgl1-mesa-glx libglib2.0-0
  ```

---

### Issue 5: `Git fatal: Could not resolve host: github.com`
- **Cause:** Temporary network disconnection or DNS failure on the PC.
- **Fix:**
  1. Check your internet connection or Wi-Fi.
  2. Flush DNS cache in Command Prompt: `ipconfig /flushdns`.
  3. Re-run `git push origin main`.

---

### Issue 6: Database Connection Warning on Startup
- **Log message:** `[DATABASE WARNING] Primary database connection failed. Falling back to local SQLite database.`
- **Explanation:** This is normal and by design. If you haven't configured a remote Neon PostgreSQL database in `.env`, WildShield AI gracefully falls back to the embedded `wildshield.db` SQLite database with zero configuration needed.

---

## 11. Repository Structure Reference

```text
Wildshield-AI-digital-twin/
|-- backend/                          # FastAPI Backend & AI Vision Server
|   |-- camera/                       # OpenCV Camera Manager & Stream Services
|   |-- services/                     # ESP32 Service, Audio Deterrents, Cloud Sync
|   |-- database.py                   # SQLAlchemy Models (PostgreSQL & SQLite)
|   |-- schemas.py                    # Pydantic Data Schemas
|   \-- server.py                     # Main FastAPI Application & YOLO Pipeline
|-- src/                              # Frontend React 19 Source Code
|   |-- components/                   # UI Modules, 3D Digital Twin, Maps, Charts
|   |-- App.jsx                       # Master React Application Entry Point
|   \-- main.jsx                      # Vite Application Mount
|-- weights/                          # AI Detection Weights Directory
|   \-- best.pt                       # Custom Trained WildShield YOLO Detection Weights
|-- public/                           # Static Web Assets & Audio Sound FX
|-- install.bat                       # 1-Click Windows Turnkey Installer
|-- install.sh                        # 1-Click Linux / macOS Turnkey Installer
|-- fast_start.bat                    # Instant 1-Click Application Launcher
|-- start_wildshield.bat              # Full System Launcher (Web + Mobile option)
|-- requirements.txt                  # Python Dependencies Specification
|-- package.json                      # Node.js Frontend Dependencies Specification
|-- .env.example                      # Central Environment Template
|-- results.csv                       # Complete Model Benchmark & Confusion Matrix
|-- confusion_matrix.csv              # Raw Counts Confusion Matrix
|-- confusion_matrix_normalized.csv   # Normalized Proportions Confusion Matrix
|-- per_class_metrics.csv             # Per-Class Precision, Recall, F1, & mAP
\-- code transfer.md                  # This Transfer & Deployment Guide
```

---
**WildShield AI Project Transfer Ready** [OK]  
All weights, configuration templates, automated installers, and dependencies are packaged for instant cloning and zero-friction deployment on any machine.
