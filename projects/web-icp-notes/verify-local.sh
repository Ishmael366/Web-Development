#!/usr/bin/env bash
set -euo pipefail
# CI-only clean local replica; never contacts a live network or handles real funds.
trap 'dfx stop >/dev/null 2>&1 || true' EXIT
dfx start --clean --background --host 127.0.0.1:4943
dfx deploy --network local
python3 tools/verify.py
