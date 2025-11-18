#!/usr/bin/env bash
# Strict mode for safety
set -euo pipefail

# PUBLIC_INTERFACE
# entrypoint.sh
# This is the container entrypoint for notes_native_app.
# It validates basic environment info, executes any provided CMD/args as PID 1,
# and if no args are supplied, keeps the container alive for inspection.
# The script avoids shell wrapping and heredocs to prevent "unexpected end of file" errors.

main() {
  # Entry point for the notes_native_app container.
  # - Validates runtime basics (bash availability, working dir).
  # - Emits guidance logs until the app is implemented.
  # - Can be extended later to build/start the native application.
  #
  # This script is intentionally minimal to ensure Docker builds
  # and starts without bash syntax errors.

  echo "[notes_native_app] EntryPoint: starting container..."
  echo "[notes_native_app] Working directory: $(pwd)"
  echo "[notes_native_app] Bash version: ${BASH_VERSION:-unknown}"

  # If arguments are provided, run them as the main process.
  if [ "$#" -gt 0 ]; then
    echo "[notes_native_app] Executing provided command: $*"
    exec "$@"
  fi

  # Placeholder for future application start logic
  # Example for Node-based start:
  # if [ -f package.json ]; then
  #   echo "[notes_native_app] Installing dependencies..."
  #   npm ci --no-audit --no-fund
  #   echo "[notes_native_app] Starting application..."
  #   exec npm start
  # fi

  # No application code yet: keep container alive for inspection.
  echo "[notes_native_app] No application command provided. Keeping container alive."
  echo "[notes_native_app] To run your app, override CMD or add start logic here."
  exec tail -f /dev/null
}

main "$@"

