#!/usr/bin/env bash
# macOS/Linux equivalent of AVVIA_VIRTUAL.bat — requires the virtual camera.
# On macOS this needs OBS 30+ installed, with its Virtual Camera started once
# and stopped (one-time setup) before running this script.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
exec ./avvia_locale.sh --virtual-camera "$@"
