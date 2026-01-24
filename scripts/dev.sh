#!/usr/bin/env bash
# Start all services for development

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "Starting roommind development environment..."

# Start Python services in background
echo "Starting speech service..."
python "$PROJECT_ROOT/services/speech/server.py" &
SPEECH_PID=$!

echo "Starting LLM service..."
python "$PROJECT_ROOT/services/llm/server.py" &
LLM_PID=$!

# Start Rust core
echo "Starting core..."
cargo run --manifest-path "$PROJECT_ROOT/Cargo.toml"

# Cleanup on exit
trap "kill $SPEECH_PID $LLM_PID 2>/dev/null" EXIT
