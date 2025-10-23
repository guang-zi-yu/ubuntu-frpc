#!/bin/bash
set -euo pipefail
# Installs frpc into /opt/frpc and registers systemd service

DEST_DIR=/opt/frpc
SERVICE_NAME=frpc.service
THIS_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "== Installing frpc service =="

if [ "$(id -u)" -ne 0 ]; then
  echo "This script must be run as root. Re-run with sudo." >&2
  exit 1
fi

mkdir -p "$DEST_DIR"
rsync -av --exclude='.git' "$THIS_DIR/" "$DEST_DIR/"

cp "$DEST_DIR/frpc.service" /etc/systemd/system/$SERVICE_NAME
systemctl daemon-reload
systemctl enable --now $SERVICE_NAME

echo "Installed and started $SERVICE_NAME"
