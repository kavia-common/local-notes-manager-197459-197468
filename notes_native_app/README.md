# notes_native_app Container

This container is scaffolded to ensure builds and starts succeed without bash syntax errors.

What was fixed:
- Added a valid Dockerfile with correct RUN syntax (single-line commands, no unterminated heredocs).
- Added an entrypoint.sh with proper shebang and LF line endings, `set -euo pipefail`, and a no-op main that logs status.
- Default CMD keeps the container alive for inspection.

Build:
  docker build -t notes_native_app:dev .

Run:
  docker run --rm -it -p 3000:3000 notes_native_app:dev

Notes:
- Replace entrypoint logic with actual native app start commands when the app code is available.
- Ensure all scripts use LF line endings to avoid `bash: -c: line 2: syntax error: unexpected end of file`.
