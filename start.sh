#!/bin/bash
set -e
# Run frpc from the script directory so relative paths (./bin, ./config) work both
# in-place and after copying to /opt/frpc by the installer.
DIR="$(cd "$(dirname "$0")" && pwd)"
exec "$DIR/bin/frpc" -c "$DIR/config/frpc.toml"