#!/bin/bash
set -euo pipefail
# Uninstalls the frpc service and removes files from /opt/frpc

DEST_DIR=/opt/frpc
SERVICE_NAME=frpc.service

if [ "$(id -u)" -ne 0 ]; then
  echo "This script must be run as root. Re-run with sudo." >&2
  exit 1
fi

echo "== Uninstalling frpc service =="
systemctl stop $SERVICE_NAME || true
systemctl disable $SERVICE_NAME || true
rm -f /etc/systemd/system/$SERVICE_NAME
systemctl daemon-reload
systemctl reset-failed

if [ -d "$DEST_DIR" ]; then
  rm -rf "$DEST_DIR"
  echo "Removed $DEST_DIR"
else
  echo "$DEST_DIR not found; nothing removed"
fi

echo "Uninstalled $SERVICE_NAME"
