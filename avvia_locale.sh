#!/usr/bin/env bash
# macOS/Linux equivalent of AVVIA_LOCALE.bat — runs VanishCam from source,
# with no Firebase/license check (same local-dev mode as the Windows .bat).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

VENV_DIR=".venv-local"
VENV_PY="${VENV_DIR}/bin/python"

PYTHON_BIN="python3"
if ! command -v "${PYTHON_BIN}" >/dev/null 2>&1; then
  PYTHON_BIN="python"
fi

if [ ! -x "${VENV_PY}" ]; then
  echo "[Vanish Lab] Creo l'ambiente Python locale..."
  "${PYTHON_BIN}" -m venv "${VENV_DIR}"
fi

if ! "${VENV_PY}" -c "import cv2, mediapipe, numpy, pyvirtualcam, pygame" >/dev/null 2>&1; then
  echo "[Vanish Lab] Installo i componenti necessari. Serve internet solo questa volta..."
  "${VENV_PY}" -m pip install --upgrade pip
  "${VENV_PY}" -m pip install -r requirements.txt
fi

echo "[Vanish Lab] Avvio la webcam..."
exec "${VENV_PY}" vanish_cam.py "$@"
