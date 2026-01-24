#!/usr/bin/env bash
# Generate gRPC code from proto files

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
PROTO_DIR="$PROJECT_ROOT/proto"

echo "Generating Python gRPC code..."
python -m grpc_tools.protoc \
    -I"$PROTO_DIR" \
    --python_out="$PROJECT_ROOT/services/common" \
    --grpc_python_out="$PROJECT_ROOT/services/common" \
    "$PROTO_DIR"/*.proto

echo "Done! Rust protos are generated via build.rs during cargo build."
