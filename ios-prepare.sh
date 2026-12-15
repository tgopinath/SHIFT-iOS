#!/usr/bin/env bash
# Copies the Photon Fusion SDK (with the App ID) into the cloned source. It's licensed by Photon and kept out of git.
set -euo pipefail
PHOTON_DIR="${PHOTON_DIR:-$HOME/Documents/shift/Assets/Photon}"
[ -d "$PHOTON_DIR/Fusion" ] || { echo "Photon Fusion SDK not found at $PHOTON_DIR (set PHOTON_DIR)." >&2; exit 1; }
rm -rf game/Assets/Photon && cp -R "$PHOTON_DIR" game/Assets/Photon
[ -f "$PHOTON_DIR.meta" ] && cp "$PHOTON_DIR.meta" game/Assets/Photon.meta || true
