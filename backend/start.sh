#!/usr/bin/env bash
set -euo pipefail

# Change to backend directory (script is located here)
cd "$(dirname "$0")"

# Export Python path to ensure `main:app` is importable
export PYTHONPATH="$(pwd)":${PYTHONPATH:-}

# Run Gunicorn with Uvicorn workers
exec gunicorn -k uvicorn.workers.UvicornWorker main:app --bind 0.0.0.0:8000 --workers 4


