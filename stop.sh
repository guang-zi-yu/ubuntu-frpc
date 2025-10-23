#!/bin/bash
set -e
# Prefer graceful stop via pkill; fall back to killall if needed.
if command -v pkill >/dev/null 2>&1; then
	pkill -f "frpc" || true
else
	killall frpc || true
fi
