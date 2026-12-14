#!/usr/bin/env bash
# macOS/Linux equivalent of AVVIA_OBS.bat — runs without the virtual camera,
# for capturing the preview window directly as an OBS Window Capture source.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
exec ./avvia_locale.sh --no-virtual-camera "$@"
