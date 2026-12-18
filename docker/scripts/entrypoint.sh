#!/bin/bash
set -e

# Benchmark start marker: the start command begins. It carries the wall-clock time in epoch milliseconds.
# The app prints the marker again on its first /version request (api/src/main.py).
BENCH_START_MS="$(date +%s%3N)"
export BENCH_START_MS
echo "::bench::start $BENCH_START_MS"

if [ "${DOWNLOAD_MODEL:-true}" = "true" ]; then
    python download_model.py --output api/src/models/v1_0
fi

exec python -m uvicorn api.src.main:app --host "${HOST:-0.0.0.0}" --port "${PORT:-8880}" --log-level debug