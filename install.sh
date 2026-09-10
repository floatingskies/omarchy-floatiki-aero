#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATE="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="${HOME}/.cache/omarchy-floatiki-aero/backup-${DATE}"
TRANSPARENT_BAR=false
NO_RELOAD=false

usage() {
  cat <<'EOF'
Install the Frutiger Aero liquid-glass theme for Omarchy.

Usage: ./install.sh [options]

Options:
  --transparent   Also apply the fully transparent bar (shell.json). Default:
                  only hypr/looknfeel.lua + shaders/ + theme/ + shell.toml are installed.
  --no-reload     Copy files only; skip `omarchy theme set` and `hyprctl reload`.
  -h, --help      Show this help.

Everything replaced is backed up to:
  ~/.cache/omarchy-floatiki-aero/backup-<timestamp>/
EOF
  exit 0
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --transparent) TRANSPARENT_BAR=true ;;
    --no-reload)   NO_RELOAD=true ;;
    -h|--help)     usage ;;
    *) echo "Unknown option: $1" >&2; usage ;;
  esac
  shift
done

if ! command -v omarchy >/dev/null 2>&1; then
  echo "error: 'omarchy' not found on PATH — this theme targets Omarchy systems." >&2
  exit 1
fi

CONFIG_DIR="${HOME}/.config"
THEME_DIR="${CONFIG_DIR}/omarchy/themes/frutiger-aero"
BACKUP_REL=""
backup_target() {
  # $1 absolute source path, $2 relative destination under $BACKUP_DIR
  if [[ -e "$1" ]]; then
    mkdir -p "$(dirname "${BACKUP_DIR}/$2")"
    cp -r "$1" "${BACKUP_DIR}/$2"
    echo "  ✓ backed up  $1"
  else
    echo "  · no existing $1 (nothing to back up)"
  fi
}

echo "== Frutiger Aero liquid-glass install =="
echo "  repo:    ${REPO_DIR}"
echo "  backup:  ${BACKUP_DIR}"
echo

mkdir -p "$BACKUP_DIR"

echo "-- Backing up existing configs --"
backup_target "${CONFIG_DIR}/hypr/looknfeel.lua"   "config/hypr/looknfeel.lua"
backup_target "${CONFIG_DIR}/hypr/glossy.frag"     "config/hypr/glossy.frag"
backup_target "${THEME_DIR}"                       "config/omarchy/themes/frutiger-aero"
backup_target "${CONFIG_DIR}/omarchy/shell.toml"   "config/omarchy/shell.toml"
if [[ "$TRANSPARENT_BAR" == true ]]; then
  backup_target "${CONFIG_DIR}/omarchy/shell.json" "config/omarchy/shell.json"
fi
echo

echo "-- Installing files --"
mkdir -p "${CONFIG_DIR}/hypr"
mkdir -p "$THEME_DIR"
cp "${REPO_DIR}/hypr/looknfeel.lua" "${CONFIG_DIR}/hypr/looknfeel.lua"
cp "${REPO_DIR}/shaders/glossy.frag" "${CONFIG_DIR}/hypr/glossy.frag"
cp -r "${REPO_DIR}/theme/."        "$THEME_DIR/"
cp "${REPO_DIR}/shell.toml"        "${CONFIG_DIR}/omarchy/shell.toml"
if [[ "$TRANSPARENT_BAR" == true ]]; then
  cp "${REPO_DIR}/shell.json" "${CONFIG_DIR}/omarchy/shell.json"
fi
echo "  ✓ hypr/looknfeel.lua            → ~/.config/hypr/looknfeel.lua"
echo "  ✓ shaders/glossy.frag           → ~/.config/hypr/glossy.frag"
echo "  ✓ theme/                        → ~/.config/omarchy/themes/frutiger-aero/"
echo "  ✓ shell.toml                    → ~/.config/omarchy/shell.toml"
if [[ "$TRANSPARENT_BAR" == true ]]; then
  echo "  ✓ shell.json                    → ~/.config/omarchy/shell.json"
fi
echo

if [[ "$NO_RELOAD" == false ]]; then
  echo "-- Activating theme --"
  omarchy theme set frutiger-aero
  echo "  ✓ theme set: frutiger-aero"
  if command -v hyprctl >/dev/null 2>&1; then
    hyprctl reload >/dev/null 2>&1 || true
    echo "  ✓ hyprland reloaded"
  fi
else
  echo "-- Skipping activation (--no-reload) --"
  echo "  Run these yourself:"
  echo "    omarchy theme set frutiger-aero"
  echo "    hyprctl reload"
fi
echo

echo "== Done =="
echo
echo "Backup (restore anytime):  ${BACKUP_DIR}"
echo
echo "To restore everything, copy the files back, e.g.:"
if [[ "$TRANSPARENT_BAR" == true ]]; then
  echo "  cp -r ${BACKUP_DIR}/config/* ~/.config/"
else
  echo "  cp ${BACKUP_DIR}/config/hypr/looknfeel.lua ~/.config/hypr/looknfeel.lua"
  echo "  cp ${BACKUP_DIR}/config/hypr/glossy.frag ~/.config/hypr/glossy.frag"
  echo "  rm -rf ~/.config/omarchy/themes/frutiger-aero"
  echo "  cp ${BACKUP_DIR}/config/omarchy/themes/frutiger-aero ~/.config/omarchy/themes/frutiger-aero"
  echo "  cp ${BACKUP_DIR}/config/omarchy/shell.toml ~/.config/omarchy/shell.toml"
fi