# syntax=docker/dockerfile:1

# Use a small Node.js base image to keep things simple for a greenfield native app container
FROM node:18-bullseye AS base

# Set working directory
WORKDIR /app

# Install a minimal set of dependencies (none for now; placeholder to demonstrate valid RUN syntax)
# Using a single line RUN to avoid bash line continuation pitfalls.
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# Copy application files (none yet except entrypoint)
COPY ./entrypoint.sh /usr/local/bin/entrypoint.sh

# Ensure entrypoint script is executable and uses LF line endings.
RUN chmod +x /usr/local/bin/entrypoint.sh

# Default environment
ENV NODE_ENV=production

# Expose a default port in case the app later provides a dev server
EXPOSE 3000

# Use a shell form entrypoint to allow simple echo/logging without syntax errors
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

# Provide a default no-op command so the container stays alive and logs guidance
CMD ["sh", "-lc", "echo 'notes_native_app container started. Add your app start command to entrypoint.sh or override CMD.' && tail -f /dev/null"]
