#!/bin/bash

# Zed passes the buffer on stdin and expects only formatted HTML on stdout.
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

# Running from the project root discovers [tool.djlint] in pyproject.toml.
# Stdin mode needs no temporary file and propagates formatter failures to Zed.
exec uv run --locked --group formatting djlint - --reformat --quiet
