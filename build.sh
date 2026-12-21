#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROFILE_DIR="$ROOT_DIR/archiso"
WORK_DIR="$ROOT_DIR/work"
OUT_DIR="$ROOT_DIR/out"

if [[ $EUID -eq 0 ]]; then
  echo "No executis build.sh com a root. mkarchiso gestionarà els permisos necessaris." >&2
  exit 1
fi

if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "No trobo mkarchiso. Instal·la el paquet archiso en un sistema Arch Linux." >&2
  exit 1
fi

mkdir -p "$WORK_DIR" "$OUT_DIR"
sudo mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$PROFILE_DIR"
