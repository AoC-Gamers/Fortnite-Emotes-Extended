#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT_DIR"
make deps-smx SMX_PLATFORM=linux
make build-smx
make package-smx
make stage-smx
