#!/bin/bash
set -euo pipefail

# Only run in remote environment (Claude Code on the web)
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# Check if dependencies are already installed
if [ -d "node_modules" ] && [ -d "node_modules/turbo" ]; then
  echo "Dependencies already installed, skipping bun install..."
else
  echo "Installing dependencies with bun..."
  if ! bun install; then
    echo "Warning: bun install failed. Dependencies may not be available."
    echo "You may need to run 'bun install' manually when network is available."
    exit 0
  fi
fi

# Check if build outputs exist for core package
if [ -d "packages/core/dist" ]; then
  echo "Build outputs exist, skipping full build..."
else
  echo "Building packages with turbo..."
  if ! turbo run make --no-update-notifier; then
    echo "Warning: Build failed. Some features may not work correctly."
    exit 0
  fi
fi

echo "Session start hook completed successfully"
