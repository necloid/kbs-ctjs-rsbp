#!/usr/bin/env bash
# Mengambil source CTJS pada commit yang dibekukan ke vendor/ctjs (tidak di-commit).
set -euo pipefail
cd "$(dirname "$0")/.."

REPO="https://github.com/Synnerz/ctjs.git"
COMMIT="$(python3 -c 'import sys; sys.path.insert(0, "src"); from kbs import config; print(config.CTJS_COMMIT)')"

if [ ! -d vendor/ctjs/.git ]; then
  git clone "$REPO" vendor/ctjs
fi
git -C vendor/ctjs fetch --quiet origin
git -C vendor/ctjs checkout --quiet "$COMMIT"
echo "vendor/ctjs @ $(git -C vendor/ctjs rev-parse --short HEAD)"
