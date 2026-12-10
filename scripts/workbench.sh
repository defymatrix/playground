#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="$ROOT_DIR/out"

mkdir -p "$OUT_DIR"

{
  echo "Playground workbench"
  echo "UTC time: $(date -u +"%Y-%m-%dT%H:%M:%SZ")"
  echo "Working directory: $ROOT_DIR"
  echo
  echo "Java:"
  java -version 2>&1 || true
  javac -version 2>&1 || true
  echo
  echo "System:"
  uname -a
  echo
  echo "Disk:"
  df -h .
} | tee "$OUT_DIR/environment.txt"

echo
echo "Workbench initialized. Add project-specific build/test commands here."
