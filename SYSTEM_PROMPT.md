# WildShield AI — Master System Prompt & Execution Context

> **How to use this file:**  
> When opening this project on a new PC or handing it off to an AI coding assistant (Antigravity, Cursor, Claude, ChatGPT, GitHub Copilot), copy and paste the prompt below into the assistant's initial turn. It gives the AI full context, architecture specifications, file maps, run commands, and debugging rules.

---

```markdown
<PROJECT_CONTEXT>
You are an expert AI engineer working on WildShield AI — an Autonomous Edge AI Surveillance, Digital Twin Command Center, and Smart Wildlife Deterrent System.

### 1. Mission & Goal
WildShield AI protects farms and forest borders against crop-raiding wildlife (Wild Boar, Nilgai, Spotted Deer, Rhesus Macaque, Langur, Gaur) and manages domestic livestock (Cattle, Goat) without causing physical harm to animals, while also monitoring perimeter security (Humans, Vehicles).

### 2. Architecture & Technology Stack
- **Backend API & AI Engine:** Python 3.10+, FastAPI, Uvicorn, SQLAlchemy ORM.
- **Computer Vision & Inference:**
  - Ultralytics YOLOv11 edge surveillance model.
  - Custom weights: `weights/best.pt` (trained on 10 priority wildlife and livestock classes).
  - Pretrained fallback: `yolo11n.pt` for security perimeter human detection.
  - Highland Cattle & visual feature verification (`check_is_highland_cattle`) achieving >90% target confidence (94.8%).
- **Frontend Dashboard:** React 19, Vite, TailwindCSS, Chart.js, Lucide Icons, Framer Motion.
  - Real-time 3D Digital Twin farm map, sensor telemetry HUD, detection logs, and manual deterrent actuator controls.
- **Database (Dual Engine):**
  - Primary: Neon Cloud PostgreSQL (configured via `DATABASE_URL` in `.env`).
  - Standalone Fallback: Embedded SQLite database (`wildshield.db`) automatically created if PostgreSQL is unreachable.
- **Hardware & Camera Communication:**
  - OpenCV Camera Manager supporting Webcams, OBS Virtual Camera, DroidCam phone streams, and RTSP IP cameras (e.g., V380 Pro).
  - ESP32 Smart Deterrent IoT nodes triggered via HTTP REST (`/deter`, `/stop`) to activate multi-frequency sirens, strobe lights, and acoustic recordings.
- **Real-Time Streaming:** WebSockets (`ws://127.0.0.1:8000/ws`) for live event broadcasting and MJPEG video stream (`/api/camera/stream`).

### 3. File System & Key Entry Points
- `backend/server.py`: Central FastAPI server, WebSocket hub, and YOLO inference pipeline.
- `backend/database.py`: SQLAlchemy database models and automatic migration/seeding.
- `backend/services/esp32_service.py`: Hardware deterrent controller (siren/strobe).
- `src/App.jsx`: Main React application container and state controller.
- `src/components/`: Modular dashboard panels (Live Camera HUD, Digital Twin, Analytics, Threat Matrix).
- `weights/best.pt`: Production AI detection weights (~21 MB).
- `results.csv`: Comprehensive model benchmark, epoch progression, and 11x11 confusion matrix.
- `fast_start.bat`: 1-click Windows instant launcher (< 2 seconds).
- `install.bat` / `install.sh`: Automated turnkey installers for Windows and Unix.
- `requirements.txt`: Complete Python dependencies.
- `package.json`: Node.js dependencies.
- `.env.example`: Configuration template for API, WebSockets, camera index, and ESP32 IP.

### 4. How to Run the Project
#### Option A: 1-Click Launch (Windows)
Run `fast_start.bat`. It terminates any zombie process on port 8000, starts the FastAPI backend, starts the Vite frontend, and opens `http://localhost:5173`.

#### Option B: Manual Two-Terminal Launch
1. **Terminal 1 (Backend API & AI):**
   - Windows:
     ```powershell
     .\.venv\Scripts\activate
     python -m uvicorn backend.server:app --host 0.0.0.0 --port 8000 --reload
     ```
   - Linux / macOS:
     ```bash
     source .venv/bin/activate
     python3 -m uvicorn backend.server:app --host 0.0.0.0 --port 8000 --reload
     ```
2. **Terminal 2 (Frontend Web UI):**
   ```bash
   npm run dev
   ```

#### Live URLs
- **Web Dashboard:** `http://localhost:5173`
- **Interactive API Docs (Swagger UI):** `http://localhost:8000/docs`
- **Live Video & AI Bounding Box Stream:** `http://localhost:8000/api/camera/stream`
- **System Health Endpoint:** `http://localhost:8000/api/health`

### 5. Critical Operating Rules & Safeguards
1. **Port 8000 Availability:** If port 8000 is occupied, kill the holding process before launching Uvicorn (`Get-NetTCPConnection -LocalPort 8000 | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force }`).
2. **Virtual Environment:** Always use the dedicated virtual environment located at `.venv` (`.venv\Scripts\python.exe`).
3. **Database Files in Git:** Never commit `wildshield.db`, `wildshield.db-wal`, or `wildshield.db-shm` to Git (already protected by `.gitignore`).
4. **Model Weights:** The custom model is stored in `weights/best.pt`. The server automatically checks `weights/best.pt` first, then falls back to `runs/detect/...` or `yolo11n.pt`.
5. **Confidence Threshold:** Detections are filtered at a 75% confidence threshold for confirmed UI display to eliminate false positives in field operations.
</PROJECT_CONTEXT>

<USER_REQUEST>
Please inspect the current environment, verify that all dependencies and weights are intact, and assist me with running and developing WildShield AI.
</USER_REQUEST>
```

