#!/usr/bin/env bash
set -euo pipefail

echo "[BOOTSTRAP] Checking tools..."
command -v terraform >/dev/null
command -v aws >/dev/null
command -v kubectl >/dev/null
command -v docker >/dev/null
command -v kustomize >/dev/null

echo "[BOOTSTRAP] Done."
