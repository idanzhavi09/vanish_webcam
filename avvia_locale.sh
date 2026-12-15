#!/usr/bin/env bash
# macOS/Linux equivalent of AVVIA_LOCALE.bat — runs VanishCam from source,
# with no Firebase/license check (same local-dev mode as the Windows .bat).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

VENV_DIR=".venv-local"
VENV_PY="${VENV_DIR}/bin/python"
MIN_PY="3.10"  # mediapipe/pyvirtualcam have no macOS arm64 wheels below this.

version_ok() {
  "$1" -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 10) else 1)" 2>/dev/null
}

find_python() {
  # Prefer the newest interpreter actually on PATH; macOS ships an ancient
  # system python3 (often 3.9) that silently shadows a newer Homebrew one
  # unless it's picked explicitly.
  for candidate in python3.13 python3.12 python3.11 python3.10 python3 python; do
    if command -v "${candidate}" >/dev/null 2>&1 && version_ok "${candidate}"; then
      command -v "${candidate}"
      return 0
    fi
  done
  return 1
}

PYTHON_BIN="$(find_python || true)"
if [ -z "${PYTHON_BIN}" ]; then
  echo "[Vanish Lab] Non trovo un Python ${MIN_PY}+ nel PATH." >&2
  echo "[Vanish Lab] Installa Homebrew (brew.sh) poi: brew install python@3.12" >&2
  exit 1
fi

if [ -x "${VENV_PY}" ] && ! version_ok "${VENV_PY}"; then
  echo "[Vanish Lab] L'ambiente esistente usa un Python troppo vecchio ($("${VENV_PY}" --version 2>&1)); lo ricreo con $(${PYTHON_BIN} --version 2>&1)..."
  rm -rf "${VENV_DIR}"
fi

if [ ! -x "${VENV_PY}" ]; then
  echo "[Vanish Lab] Creo l'ambiente Python locale con $(${PYTHON_BIN} --version 2>&1)..."
  "${PYTHON_BIN}" -m venv "${VENV_DIR}"
fi

if ! "${VENV_PY}" -c "import cv2, mediapipe, numpy, pyvirtualcam, pygame" >/dev/null 2>&1; then
  echo "[Vanish Lab] Installo i componenti necessari. Serve internet solo questa volta..."
  "${VENV_PY}" -m pip install --upgrade pip
  "${VENV_PY}" -m pip install -r requirements.txt
fi

echo "[Vanish Lab] Avvio la webcam..."
exec "${VENV_PY}" vanish_cam.py "$@"
